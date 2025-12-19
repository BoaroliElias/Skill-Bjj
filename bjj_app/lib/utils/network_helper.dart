import 'dart:io';
import 'package:dio/dio.dart';

class NetworkHelper {
  static bool isNetworkError(dynamic error) {
    if (error is DioException) {
      return error.type == DioExceptionType.connectionTimeout ||
          error.type == DioExceptionType.receiveTimeout ||
          error.type == DioExceptionType.connectionError ||
          error.type == DioExceptionType.sendTimeout;
    }
    return error is SocketException;
  }

  static String getErrorMessage(dynamic error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.receiveTimeout:
        case DioExceptionType.sendTimeout:
          return 'Tempo de conexão esgotado. Verifique sua internet.';
        case DioExceptionType.connectionError:
          return 'Erro de conexão. Verifique sua internet.';
        case DioExceptionType.badResponse:
          if (error.response?.statusCode == 401) {
            return 'Sessão expirada. Faça login novamente.';
          }
          if (error.response?.statusCode == 404) {
            return 'Recurso não encontrado.';
          }
          if (error.response?.statusCode == 500) {
            return 'Erro no servidor. Tente novamente mais tarde.';
          }
          return error.response?.data?['mensagem'] ?? 'Erro na requisição';
        case DioExceptionType.cancel:
          return 'Requisição cancelada.';
        default:
          return 'Erro de conexão. Verifique sua internet.';
      }
    }
    
    if (error is SocketException) {
      return 'Sem conexão com a internet.';
    }
    
    return 'Erro desconhecido: ${error.toString()}';
  }

  static bool isOffline(dynamic error) {
    return isNetworkError(error) || error is SocketException;
  }
}

