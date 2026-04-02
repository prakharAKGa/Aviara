class ApiUrls {
  ApiUrls._();

  static const String baseUrl = 'https://jsonplaceholder.typicode.com';
  static const String users = '/users';

  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
}
