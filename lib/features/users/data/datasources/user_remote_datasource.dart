import '../../../../core/api/api_client.dart';
import '../../../../core/api/api_urls.dart';
import '../models/user_model.dart';

abstract class UserRemoteDataSource {
  Future<List<UserListingModel>> getUsers();
}

class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  final ApiClientService client;

  UserRemoteDataSourceImpl({required this.client});

  @override
  Future<List<UserListingModel>> getUsers() async {
    final response = await client.get(ApiUrls.users);
    
    if (response.data != null) {
      final List<dynamic> jsonList = response.data;
      return jsonList.map((json) => UserListingModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load users');
    }
  }
}
