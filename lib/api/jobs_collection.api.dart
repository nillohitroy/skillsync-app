import 'package:dio/dio.dart';
import 'package:nowa_runtime/nowa_runtime.dart';

@NowaGenerated({'editor': 'api'})
class JobsCollection {
  factory JobsCollection() {
    return _instance;
  }

  JobsCollection._();

  final Dio _dioClient = Dio();

  @NowaGenerated({'loader': 'api_client_getter'})
  Dio get dioClient {
    return _dioClient;
  }

  static final JobsCollection _instance = JobsCollection._();

  Future<Response<dynamic>> getAllJobs() async {
    final Response res = await dioClient.get(
      'https://skillsync-tkt5.onrender.com/jobs',
      options: Options(headers: {'accept': 'application/json'}),
    );
    return res;
  }
}
