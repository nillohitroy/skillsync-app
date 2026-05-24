import 'package:dio/dio.dart';
import 'package:nowa_runtime/nowa_runtime.dart';

@NowaGenerated({'editor': 'api'})
class AiCollection {
  factory AiCollection() {
    return _instance;
  }

  AiCollection._();

  final Dio _dioClient = Dio();

  @NowaGenerated({'loader': 'api_client_getter'})
  Dio get dioClient {
    return _dioClient;
  }

  static final AiCollection _instance = AiCollection._();

  Future<Response<dynamic>> queryAi() async {
    final Response res = await dioClient.post(
      'https://skillsync-tkt5.onrender.com/ai/query',
      options: Options(headers: {'Content-Type': 'application/json'}),
      data: '{"query": "Hello"}',
    );
    return res;
  }
}
