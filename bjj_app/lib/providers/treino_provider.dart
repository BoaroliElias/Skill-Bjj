import 'package:flutter/foundation.dart';
import '../models/treino.dart';
import '../services/api_service.dart';
import '../services/local_db_service.dart';
import '../services/sync_service.dart';

class TreinoProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  final LocalDbService _localDbService = LocalDbService();
  final SyncService _syncService = SyncService();

  List<Treino> _treinos = [];
  bool _isLoading = false;
  String? _errorMessage;
  int _currentPage = 1;
  bool _hasMore = true;

  List<Treino> get treinos => _treinos;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get hasMore => _hasMore;

  // Carregar treinos (primeiro do local, depois sincronizar)
  Future<void> loadTreinos({bool refresh = false}) async {
    if (refresh) {
      _currentPage = 1;
      _treinos = [];
      _hasMore = true;
    }

    if (_isLoading || !_hasMore) return;

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Primeiro, carregar do banco local
      final localTreinos = await _localDbService.getTreinos();
      
      if (refresh || localTreinos.isEmpty) {
        // Se não há dados locais ou é refresh, buscar da API
        final response = await _apiService.getTreinos(
          page: _currentPage,
          pageSize: 20,
        );

        final treinosData = response['dados'] as List;
        final newTreinos = treinosData
            .map((json) => Treino.fromJson(json as Map<String, dynamic>))
            .toList();

        // Salvar no banco local
        for (var treino in newTreinos) {
          await _localDbService.saveTreino(treino);
        }

        if (refresh) {
          _treinos = newTreinos;
        } else {
          _treinos.addAll(newTreinos);
        }

        final totalPaginas = response['totalPaginas'] as int;
        _hasMore = _currentPage < totalPaginas;
        _currentPage++;
      } else {
        // Usar dados locais
        _treinos = localTreinos;
        // Tentar sincronizar em background
        _syncTreinos();
      }
    } catch (e) {
      // Se falhar a API, usar dados locais
      try {
        _treinos = await _localDbService.getTreinos();
        // Se conseguiu carregar do local, não mostrar erro
        if (_treinos.isNotEmpty) {
          _errorMessage = null;
        } else {
          _errorMessage = 'Erro ao carregar treinos. Verifique sua conexão.';
        }
      } catch (localError) {
        _errorMessage = 'Erro ao carregar treinos: ${e.toString()}';
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Sincronizar treinos em background
  Future<void> _syncTreinos() async {
    try {
      final result = await _syncService.syncAll();
      if (result.success) {
        // Recarregar treinos após sincronização
        await loadTreinos(refresh: true);
      }
    } catch (e) {
      // Falha silenciosa - usar dados locais
    }
  }

  // Sincronizar manualmente
  Future<void> syncNow() async {
    _isLoading = true;
    notifyListeners();

    try {
      final result = await _syncService.syncAll();
      if (result.success) {
        await loadTreinos(refresh: true);
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Criar treino
  Future<bool> createTreino(Treino treino) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Salvar local primeiro (offline-first)
      final localId = await _localDbService.saveTreino(treino);
      final treinoLocal = treino.copyWith(id: localId);

      // Adicionar à lista local
      _treinos.insert(0, treinoLocal);
      notifyListeners();

      // Tentar sincronizar com API
      try {
        final treinoCriado = await _apiService.createTreino(treino);
        // Atualizar com ID do servidor
        final index = _treinos.indexWhere((t) => t.id == localId);
        if (index != -1) {
          _treinos[index] = treinoCriado.copyWith(sincronizado: true);
          await _localDbService.saveTreino(_treinos[index]);
        }
      } catch (apiError) {
        // Manter versão local - será sincronizada depois
      }

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Erro ao criar treino: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Atualizar treino
  Future<bool> updateTreino(Treino treino) async {
    if (treino.id == null) return false;

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Atualizar local primeiro
      final treinoAtualizado = treino.copyWith(
        dataAtualizacao: DateTime.now(),
        sincronizado: false,
      );
      await _localDbService.saveTreino(treinoAtualizado);

      // Atualizar na lista
      final index = _treinos.indexWhere((t) => t.id == treino.id);
      if (index != -1) {
        _treinos[index] = treinoAtualizado;
      }

      notifyListeners();

      // Tentar sincronizar com API
      try {
        final treinoSync = await _apiService.updateTreino(treino.id!, treino);
        final index = _treinos.indexWhere((t) => t.id == treino.id);
        if (index != -1) {
          _treinos[index] = treinoSync.copyWith(sincronizado: true);
          await _localDbService.saveTreino(_treinos[index]);
        }
      } catch (apiError) {
        // Manter versão local - será sincronizada depois
      }

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Erro ao atualizar treino: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Excluir treino
  Future<bool> deleteTreino(int id) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Remover local primeiro
      await _localDbService.deleteTreino(id);
      _treinos.removeWhere((t) => t.id == id);
      notifyListeners();

      // Tentar excluir na API
      try {
        await _apiService.deleteTreino(id);
      } catch (apiError) {
        // Se falhar, manter exclusão local
      }

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Erro ao excluir treino: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Obter treino por ID
  Treino? getTreinoById(int id) {
    try {
      return _treinos.firstWhere((t) => t.id == id);
    } catch (e) {
      return null;
    }
  }

  // Limpar erros
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}

