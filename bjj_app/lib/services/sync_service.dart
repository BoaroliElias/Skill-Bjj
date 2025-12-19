import 'dart:async';
import '../models/treino.dart';
import '../services/api_service.dart';
import '../services/local_db_service.dart';

class SyncService {
  final ApiService _apiService = ApiService();
  final LocalDbService _localDbService = LocalDbService();
  bool _isSyncing = false;
  StreamController<SyncStatus>? _statusController;

  Stream<SyncStatus>? get statusStream => _statusController?.stream;

  bool get isSyncing => _isSyncing;

  // Sincronizar todos os treinos pendentes
  Future<SyncResult> syncAll() async {
    if (_isSyncing) {
      return SyncResult(success: false, message: 'Sincronização já em andamento');
    }

    _isSyncing = true;
    _notifyStatus('inProgress', 'Iniciando sincronização...');

    try {
      // 1. Buscar treinos não sincronizados
      final treinosPendentes = await _localDbService.getTreinosNaoSincronizados();
      _notifyStatus('inProgress', '${treinosPendentes.length} treinos pendentes');

      int sucessos = 0;
      int falhas = 0;

      // 2. Sincronizar cada treino pendente
      for (var treino in treinosPendentes) {
        try {
          if (treino.id == null) {
            // Criar novo treino na API
            final treinoCriado = await _apiService.createTreino(treino);
            // Atualizar no banco local com ID do servidor
            await _localDbService.saveTreino(
              treinoCriado.copyWith(sincronizado: true),
            );
          } else {
            // Atualizar treino existente na API
            final treinoAtualizado = await _apiService.updateTreino(treino.id!, treino);
            // Atualizar no banco local
            await _localDbService.saveTreino(
              treinoAtualizado.copyWith(sincronizado: true),
            );
          }
          sucessos++;
        } catch (e) {
          falhas++;
          // Continuar com os próximos mesmo se um falhar
        }
      }

      // 3. Buscar treinos atualizados da API
      _notifyStatus('inProgress', 'Buscando atualizações do servidor...');
      try {
        final response = await _apiService.getTreinos(page: 1, pageSize: 100);
        final treinosApi = (response['dados'] as List)
            .map((json) => Treino.fromJson(json as Map<String, dynamic>))
            .toList();

        // Atualizar banco local com dados do servidor
        for (var treinoApi in treinosApi) {
          await _localDbService.saveTreino(
            treinoApi.copyWith(sincronizado: true),
          );
        }
      } catch (e) {
        // Falha ao buscar atualizações não é crítica
      }

      _notifyStatus(
        'completed',
        'Sincronização concluída: $sucessos sucessos, $falhas falhas',
      );

      return SyncResult(
        success: true,
        message: 'Sincronizado: $sucessos sucessos, $falhas falhas',
        sucessos: sucessos,
        falhas: falhas,
      );
    } catch (e) {
      _notifyStatus('error', 'Erro na sincronização: ${e.toString()}');
      return SyncResult(
        success: false,
        message: 'Erro: ${e.toString()}',
      );
    } finally {
      _isSyncing = false;
    }
  }

  // Sincronizar apenas um treino específico
  Future<bool> syncTreino(Treino treino) async {
    try {
      if (treino.id == null) {
        final treinoCriado = await _apiService.createTreino(treino);
        await _localDbService.saveTreino(
          treinoCriado.copyWith(sincronizado: true),
        );
      } else {
        final treinoAtualizado = await _apiService.updateTreino(treino.id!, treino);
        await _localDbService.saveTreino(
          treinoAtualizado.copyWith(sincronizado: true),
        );
      }
      return true;
    } catch (e) {
      return false;
    }
  }

  void _notifyStatus(String status, String message, [double? progress]) {
    _statusController?.add(SyncStatus(
      status: status,
      message: message,
      progress: progress,
    ));
  }

  void startListening() {
    _statusController ??= StreamController<SyncStatus>.broadcast();
  }

  void stopListening() {
    _statusController?.close();
    _statusController = null;
  }
}

class SyncStatus {
  final String status; // 'idle', 'inProgress', 'completed', 'error'
  final String message;
  final double? progress;

  SyncStatus({
    required this.status,
    required this.message,
    this.progress,
  });

  static SyncStatus idle = SyncStatus(status: 'idle', message: '');
  static SyncStatus inProgress = SyncStatus(status: 'inProgress', message: '');
  static SyncStatus completed = SyncStatus(status: 'completed', message: '');
  static SyncStatus error = SyncStatus(status: 'error', message: '');
}

class SyncResult {
  final bool success;
  final String message;
  final int sucessos;
  final int falhas;

  SyncResult({
    required this.success,
    required this.message,
    this.sucessos = 0,
    this.falhas = 0,
  });
}

