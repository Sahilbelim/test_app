import '../datasource/auth_remote_datasource.dart';
import '../models/user_model.dart';

class AuthRepositoryImpl {
  final AuthRemoteDataSource _remoteDataSource;

  AuthRepositoryImpl(this._remoteDataSource);

  Future<UserModel> login(String email, String password) {
    return _remoteDataSource.login(email, password);
  }

  Future<UserModel> register(
      String name, String email, String password) {
    return _remoteDataSource.register(name, email, password);
  }

  Future<void> logout() {
    return _remoteDataSource.logout();
  }
}