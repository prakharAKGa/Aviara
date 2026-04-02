import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/user_repository.dart';
import '../datasources/user_local_datasource.dart';
import '../datasources/user_remote_datasource.dart';

class UserRepositoryImpl implements UserRepository {
  final UserRemoteDataSource remoteDataSource;
  final UserLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  UserRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  Future<List<UserEntity>> getUsers() async {
    if (await networkInfo.isConnected) {
      try {
        final remoteUsers = await remoteDataSource.getUsers();
        await localDataSource.cacheUsers(remoteUsers);
        return remoteUsers.map((model) => model.toEntity()).toList();
      } catch (e) {
        throw const ServerFailure('Failed to fetch users from server');
      }
    } else {
      try {
        final localUsers = await localDataSource.getLastUsers();
        return localUsers.map((model) => model.toEntity()).toList();
      } catch (e) {
        throw const CacheFailure('No cached data available');
      }
    }
  }
}
