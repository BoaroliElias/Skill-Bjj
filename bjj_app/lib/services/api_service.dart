import 'package:dio/dio.dart';
import '../utils/constants.dart';
import '../models/user.dart';
import '../models/treino.dart';

class ApiService {
  late Dio _dio;
  String? _token;

  ApiService() {
    _dio = Dio(BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {
        'Content-Type': 'application/json',
      },
    ));

    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        if (_token != null) {
          options.headers['Authorization'] = 'Bearer $_token';
        }
        return handler.next(options);
      },
    ));
  }

  void setToken(String token) {
    _token = token;
  }

  void clearToken() {
    _token = null;
  }

  // Autenticação
  Future<Map<String, dynamic>> login(String email, String senha) async {
    try {
      final response = await _dio.post(
        ApiConstants.login,
        data: {
          'email': email,
          'senha': senha,
        },
      );
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> register(String nome, String email, String senha) async {
    try {
      final response = await _dio.post(
        ApiConstants.register,
        data: {
          'nome': nome,
          'email': email,
          'senha': senha,
        },
      );
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // Treinos
  Future<Map<String, dynamic>> getTreinos({
    int page = 1,
    int pageSize = AppConstants.pageSize,
    DateTime? dataInicio,
    DateTime? dataFim,
  }) async {
    try {
      final queryParams = <String, dynamic>{
        'page': page,
        'pageSize': pageSize,
      };

      if (dataInicio != null) {
        queryParams['dataInicio'] = dataInicio.toIso8601String();
      }
      if (dataFim != null) {
        queryParams['dataFim'] = dataFim.toIso8601String();
      }

      final response = await _dio.get(
        ApiConstants.treinos,
        queryParameters: queryParams,
      );
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Treino> getTreino(int id) async {
    try {
      final response = await _dio.get('${ApiConstants.treinos}/$id');
      return Treino.fromJson(response.data);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Treino> createTreino(Treino treino) async {
    try {
      final response = await _dio.post(
        ApiConstants.treinos,
        data: treino.toJson(),
      );
      return Treino.fromJson(response.data);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Treino> updateTreino(int id, Treino treino) async {
    try {
      final response = await _dio.put(
        '${ApiConstants.treinos}/$id',
        data: treino.toJson(),
      );
      return Treino.fromJson(response.data);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<void> deleteTreino(int id) async {
    try {
      await _dio.delete('${ApiConstants.treinos}/$id');
    } catch (e) {
      throw _handleError(e);
    }
  }

  String _handleError(dynamic error) {
    if (error is DioException) {
      if (error.response != null) {
        final statusCode = error.response?.statusCode;
        final data = error.response?.data;
        
        if (statusCode == 401) {
          return 'Sessão expirada. Faça login novamente.';
        }
        if (statusCode == 404) {
          return 'Recurso não encontrado.';
        }
        if (statusCode == 500) {
          return 'Erro no servidor. Tente novamente mais tarde.';
        }
        
        return data?['mensagem'] ?? data?['message'] ?? 'Erro na requisição';
      } else if (error.type == DioExceptionType.connectionTimeout ||
          error.type == DioExceptionType.receiveTimeout ||
          error.type == DioExceptionType.sendTimeout) {
        return 'Tempo de conexão esgotado. Verifique sua internet.';
      } else if (error.type == DioExceptionType.connectionError) {
        return 'Erro de conexão. Verifique sua internet.';
      } else if (error.type == DioExceptionType.cancel) {
        return 'Requisição cancelada.';
      }
    }
    return 'Erro desconhecido: ${error.toString()}';
  }
}

