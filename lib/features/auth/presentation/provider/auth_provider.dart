// import 'package:chatapp/core/storage/local_storage.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../../data/datasource/auth_remote_datasource.dart';
// import '../../data/repository/auth_repository_impl.dart';
// import '../../data/models/user_model.dart';
//
// final authRepositoryProvider = Provider<AuthRepositoryImpl>((ref) {
//   return AuthRepositoryImpl(AuthRemoteDataSource());
// });
//
// final authProvider =
// StateNotifierProvider<AuthNotifier, AsyncValue<UserModel?>>(
//       (ref) => AuthNotifier(ref.read(authRepositoryProvider)),
// );
//
// class AuthNotifier extends StateNotifier<AsyncValue<UserModel?>> {
//   final AuthRepositoryImpl _repository;
//
//   AuthNotifier(this._repository) : super(const AsyncValue.data(null));
//
//   Future<void> login(String email, String password) async {
//     state = const AsyncValue.loading();
//
//     try {
//       final user = await _repository.login(email, password);
//       state = AsyncValue.data(user);
//     } catch (e) {
//       state = AsyncValue.error(e.toString(), StackTrace.current);
//     }
//   }
//
//   Future<void> register(
//       String name, String email, String password) async {
//     state = const AsyncValue.loading();
//
//     try {
//       final user = await _repository.register(name, email, password);
//       state = AsyncValue.data(user);
//     } catch (e) {
//       state = AsyncValue.error(e.toString(), StackTrace.current);
//     }
//   }
//
//   // Future<void> logout() async {
//   //   await _repository.logout();
//   //   state = const AsyncValue.data(null);
//   // }
//
//   Future<void> logout() async {
//     await LocalStorage.clearTokens();
//     state = const AsyncValue.data(null);
//   }
// }

import 'package:chatapp/core/network/socket_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:chatapp/core/storage/local_storage.dart';
import '../../data/datasource/auth_remote_datasource.dart';
import '../../data/repository/auth_repository_impl.dart';
import '../../data/models/user_model.dart';

final authRepositoryProvider = Provider<AuthRepositoryImpl>((ref) {
  return AuthRepositoryImpl(AuthRemoteDataSource());
});

final authProvider =
StateNotifierProvider<AuthNotifier, AsyncValue<UserModel?>>(
      (ref) => AuthNotifier(ref.read(authRepositoryProvider)),
);

class AuthNotifier extends StateNotifier<AsyncValue<UserModel?>> {
  final AuthRepositoryImpl _repository;

  AuthNotifier(this._repository)
      : super(const AsyncValue.data(null));

  /// 🔥 Easy access to current logged user
  UserModel? get currentUser => state.valueOrNull;

  /// 🔐 LOGIN
  Future<void> login(String email, String password) async {
    state = const AsyncValue.loading();

    try {
      final user = await _repository.login(email, password);
      await LocalStorage.saveUserId(user.id);
      await SocketService().connect();
      state = AsyncValue.data(user);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }


  /// 📝 REGISTER
  Future<void> register(
      String name, String email, String password) async {
    state = const AsyncValue.loading();

    try {
      final user = await _repository.register(name, email, password);
      state = AsyncValue.data(user);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  /// 🚪 LOGOUT (JWT style)
  Future<void> logout() async {
    await LocalStorage.clearTokens();
    state = const AsyncValue.data(null);
  }

  /// 🔄 Optional: Restore session (for splash later)
  Future<bool> hasValidSession() async {
    final token = await LocalStorage.getAccessToken();
    return token != null;
  }
}