import 'package:dio/dio.dart';
import '../models/user_model.dart';
import '../models/repository_model.dart';

class GitHubService {
  final Dio _dio = Dio(BaseOptions(
    baseUrl: 'https://api.github.com',
    headers: {
      'Accept': 'application/vnd.github.v3+json',
    },
  ));

  Future<UserModel> getUser(String username) async {
    try {
      final response = await _dio.get('/users/$username');
      return UserModel.fromJson(response.data);
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        throw Exception('User not found');
      }
      throw Exception('Failed to load user: ${e.message}');
    }
  }

  Future<List<RepositoryModel>> getUserRepositories(String username) async {
    try {
      final response = await _dio.get('/users/$username/repos');
      List<dynamic> data = response.data;
      return data.map((json) => RepositoryModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw Exception('Failed to load repositories: ${e.message}');
    }
  }
}