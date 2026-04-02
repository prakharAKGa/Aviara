import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';

abstract class UserLocalDataSource {
  Future<void> cacheUsers(List<UserListingModel> usersToCache);
  Future<List<UserListingModel>> getLastUsers();
}

const cachedUsersKey = 'CACHED_USERS';

class UserLocalDataSourceImpl implements UserLocalDataSource {
  final SharedPreferences sharedPreferences;

  UserLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<void> cacheUsers(List<UserListingModel> usersToCache) {
    final List<Map<String, dynamic>> jsonList = usersToCache.map((user) => user.toJson()).toList();
    return sharedPreferences.setString(
      cachedUsersKey,
      jsonEncode(jsonList),
    );
  }

  @override
  Future<List<UserListingModel>> getLastUsers() {
    final jsonString = sharedPreferences.getString(cachedUsersKey);
    if (jsonString != null) {
      final List<dynamic> jsonList = jsonDecode(jsonString);
      return Future.value(jsonList.map((json) => UserListingModel.fromJson(json)).toList());
    } else {
      throw Exception('No cached users found');
    }
  }
}
