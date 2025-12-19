class ApiConstants {
  // Altere para a URL da sua API em produção
  static const String baseUrl = 'http://localhost:5000/api';
  
  // Endpoints
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String treinos = '/treinos';
}

class AppConstants {
  static const String tokenKey = 'auth_token';
  static const String userKey = 'user_data';
  static const int pageSize = 20;
}

