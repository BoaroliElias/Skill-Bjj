import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/treino.dart';

class LocalDbService {
  static Database? _database;
  static const String _dbName = 'bjj_app.db';
  static const int _dbVersion = 1;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), _dbName);
    return await openDatabase(
      path,
      version: _dbVersion,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    // TODO: Criar tabelas
    // Tabela de treinos
    await db.execute('''
      CREATE TABLE treinos (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        server_id INTEGER,
        usuario_id INTEGER,
        data TEXT NOT NULL,
        duracao_minutos INTEGER NOT NULL,
        tipo TEXT NOT NULL,
        anotacoes TEXT,
        sincronizado INTEGER DEFAULT 0,
        data_criacao TEXT,
        data_atualizacao TEXT
      )
    ''');

    // Tabela de técnicas
    await db.execute('''
      CREATE TABLE tecnicas (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nome TEXT NOT NULL UNIQUE
      )
    ''');

    // Tabela de relacionamento treino-técnica
    await db.execute('''
      CREATE TABLE treino_tecnicas (
        treino_id INTEGER,
        tecnica_id INTEGER,
        PRIMARY KEY (treino_id, tecnica_id),
        FOREIGN KEY (treino_id) REFERENCES treinos(id),
        FOREIGN KEY (tecnica_id) REFERENCES tecnicas(id)
      )
    ''');
  }

  // Obter todos os treinos
  Future<List<Treino>> getTreinos() async {
    final db = await database;
    final treinosMap = await db.query(
      'treinos',
      orderBy: 'data DESC',
    );

    final treinos = <Treino>[];

    for (var treinoMap in treinosMap) {
      final treinoId = treinoMap['id'] as int;
      
      // Buscar técnicas do treino
      final tecnicasMap = await db.rawQuery('''
        SELECT t.nome 
        FROM tecnicas t
        INNER JOIN treino_tecnicas tt ON t.id = tt.tecnica_id
        WHERE tt.treino_id = ?
      ''', [treinoId]);

      final tecnicas = tecnicasMap
          .map((map) => map['nome'] as String)
          .toList();

      final treino = Treino(
        id: treinoMap['server_id'] as int? ?? treinoId,
        data: DateTime.parse(treinoMap['data'] as String),
        duracaoMinutos: treinoMap['duracao_minutos'] as int,
        tipo: treinoMap['tipo'] as String,
        tecnicas: tecnicas,
        anotacoes: treinoMap['anotacoes'] as String?,
        sincronizado: (treinoMap['sincronizado'] as int) == 1,
        dataCriacao: treinoMap['data_criacao'] != null
            ? DateTime.parse(treinoMap['data_criacao'] as String)
            : null,
        dataAtualizacao: treinoMap['data_atualizacao'] != null
            ? DateTime.parse(treinoMap['data_atualizacao'] as String)
            : null,
      );

      treinos.add(treino);
    }

    return treinos;
  }

  // Salvar treino (insert ou update)
  Future<int> saveTreino(Treino treino) async {
    final db = await database;
    
    // Verificar se já existe (por server_id ou id local)
    int? localId;
    if (treino.id != null) {
      final existing = await db.query(
        'treinos',
        where: 'server_id = ? OR id = ?',
        whereArgs: [treino.id, treino.id],
        limit: 1,
      );

      if (existing.isNotEmpty) {
        localId = existing.first['id'] as int;
      }
    }

    final treinoData = {
      'server_id': treino.id,
      'data': treino.data.toIso8601String(),
      'duracao_minutos': treino.duracaoMinutos,
      'tipo': treino.tipo,
      'anotacoes': treino.anotacoes,
      'sincronizado': treino.sincronizado ? 1 : 0,
      'data_criacao': (treino.dataCriacao ?? DateTime.now()).toIso8601String(),
      'data_atualizacao': treino.dataAtualizacao?.toIso8601String(),
    };

    if (localId != null) {
      // Update
      await db.update(
        'treinos',
        treinoData,
        where: 'id = ?',
        whereArgs: [localId],
      );
    } else {
      // Insert
      localId = await db.insert('treinos', treinoData);
    }

    // Salvar técnicas
    await _saveTecnicas(db, localId, treino.tecnicas);

    return localId;
  }

  // Salvar técnicas de um treino
  Future<void> _saveTecnicas(
      Database db, int treinoId, List<String> tecnicas) async {
    // Remover técnicas antigas
    await db.delete(
      'treino_tecnicas',
      where: 'treino_id = ?',
      whereArgs: [treinoId],
    );

    // Inserir novas técnicas
    for (var nomeTecnica in tecnicas) {
      // Buscar ou criar técnica
      var tecnicaResult = await db.query(
        'tecnicas',
        where: 'nome = ?',
        whereArgs: [nomeTecnica],
        limit: 1,
      );

      int tecnicaId;
      if (tecnicaResult.isEmpty) {
        tecnicaId = await db.insert('tecnicas', {'nome': nomeTecnica});
      } else {
        tecnicaId = tecnicaResult.first['id'] as int;
      }

      // Relacionar treino com técnica
      await db.insert('treino_tecnicas', {
        'treino_id': treinoId,
        'tecnica_id': tecnicaId,
      });
    }
  }

  // Excluir treino
  Future<void> deleteTreino(int id) async {
    final db = await database;
    
    // Buscar ID local
    final treinoResult = await db.query(
      'treinos',
      where: 'server_id = ? OR id = ?',
      whereArgs: [id, id],
      limit: 1,
    );

    if (treinoResult.isEmpty) return;

    final localId = treinoResult.first['id'] as int;

    // Excluir relacionamentos
    await db.delete(
      'treino_tecnicas',
      where: 'treino_id = ?',
      whereArgs: [localId],
    );

    // Excluir treino
    await db.delete(
      'treinos',
      where: 'id = ?',
      whereArgs: [localId],
    );
  }

  // Obter treinos não sincronizados
  Future<List<Treino>> getTreinosNaoSincronizados() async {
    final db = await database;
    final treinosMap = await db.query(
      'treinos',
      where: 'sincronizado = 0',
      orderBy: 'data DESC',
    );

    final treinos = <Treino>[];

    for (var treinoMap in treinosMap) {
      final treinoId = treinoMap['id'] as int;
      
      // Buscar técnicas
      final tecnicasMap = await db.rawQuery('''
        SELECT t.nome 
        FROM tecnicas t
        INNER JOIN treino_tecnicas tt ON t.id = tt.tecnica_id
        WHERE tt.treino_id = ?
      ''', [treinoId]);

      final tecnicas = tecnicasMap
          .map((map) => map['nome'] as String)
          .toList();

      final treino = Treino(
        id: treinoMap['server_id'] as int?,
        data: DateTime.parse(treinoMap['data'] as String),
        duracaoMinutos: treinoMap['duracao_minutos'] as int,
        tipo: treinoMap['tipo'] as String,
        tecnicas: tecnicas,
        anotacoes: treinoMap['anotacoes'] as String?,
        sincronizado: false,
        dataCriacao: treinoMap['data_criacao'] != null
            ? DateTime.parse(treinoMap['data_criacao'] as String)
            : null,
        dataAtualizacao: treinoMap['data_atualizacao'] != null
            ? DateTime.parse(treinoMap['data_atualizacao'] as String)
            : null,
      );

      treinos.add(treino);
    }

    return treinos;
  }

  // Limpar todos os dados (útil para testes)
  Future<void> clearAll() async {
    final db = await database;
    await db.delete('treino_tecnicas');
    await db.delete('treinos');
    await db.delete('tecnicas');
  }
}

