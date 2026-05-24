import 'package:dio/dio.dart';
import 'package:nowa_runtime/nowa_runtime.dart';

@NowaGenerated({'editor': 'api'})
class AuthCollection {
  factory AuthCollection() {
    return _instance;
  }

  AuthCollection._();

  final Dio _dioClient = Dio();

  @NowaGenerated({'loader': 'api_client_getter'})
  Dio get dioClient {
    return _dioClient;
  }

  static final AuthCollection _instance = AuthCollection._();

  Future<Response<dynamic>> register() async {
    final Response res = await dioClient.post(
      'https://skillsync-tkt5.onrender.com/auth/register',
      options: Options(headers: {'Content-Type': 'application/json'}),
      data:
          '{"full_name": "Test User", "email": "test@example.com", "password": "password123", "role": "student"}',
    );
    return res;
  }

  Future<Response<dynamic>> login() async {
    final Response res = await dioClient.post(
      'https://skillsync-tkt5.onrender.com/login',
      options: Options(headers: {'Content-Type': 'application/json'}),
      data: '{"username": "test@example.com", "password": "password123"}',
    );
    return res;
  }

  Future<Response<dynamic>> loginUser() async {
    final Response res = await dioClient.post(
      'https://skillsync-tkt5.onrender.com/auth/login',
      options: Options(headers: {'Content-Type': 'application/json'}),
      data: '{"email": "{{email}}", "password": "{{password}}"}',
    );
    return res;
  }
}
