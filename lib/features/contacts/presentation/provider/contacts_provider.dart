// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../../data/datasource/contacts_remote_datasource.dart';
// import '../../data/repository/contacts_repository_impl.dart';
// import '../../data/models/contact_model.dart';
//
// final contactsRepositoryProvider =
// Provider<ContactsRepositoryImpl>((ref) {
//   return ContactsRepositoryImpl(ContactsRemoteDataSource());
// });
//
// final contactsProvider =
// StateNotifierProvider<ContactsNotifier, AsyncValue<List<ContactModel>>>(
//       (ref) => ContactsNotifier(ref.read(contactsRepositoryProvider)),
// );
//
// class ContactsNotifier
//     extends StateNotifier<AsyncValue<List<ContactModel>>> {
//   final ContactsRepositoryImpl _repository;
//
//   ContactsNotifier(this._repository)
//       : super(const AsyncValue.loading()) {
//     loadContacts();
//   }
//
//   Future<void> loadContacts() async {
//     try {
//       final contacts = await _repository.getContacts();
//       state = AsyncValue.data(contacts);
//     } catch (e) {
//       state = AsyncValue.error(e.toString(), StackTrace.current);
//     }
//   }
// }

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasource/contacts_remote_datasource.dart';
import '../../data/repository/contacts_repository_impl.dart';
import '../../data/models/contact_model.dart';

final contactsRepositoryProvider =
Provider<ContactsRepositoryImpl>((ref) {
  return ContactsRepositoryImpl(ContactsRemoteDataSource());
});

final contactsProvider =
StateNotifierProvider<ContactsNotifier,
    AsyncValue<List<ContactModel>>>(
      (ref) => ContactsNotifier(ref.read(contactsRepositoryProvider)),
);

class ContactsNotifier
    extends StateNotifier<AsyncValue<List<ContactModel>>> {
  final ContactsRepositoryImpl _repository;

  ContactsNotifier(this._repository)
      : super(const AsyncValue.loading()) {
    loadContacts();
  }

  /// 🔹 Load Accepted Contacts
  Future<void> loadContacts() async {
    try {
      final contacts = await _repository.getContacts();
      state = AsyncValue.data(contacts);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  /// 🔍 Search
  Future<List<ContactModel>> search(String query) async {
    return await _repository.searchUsers(query);
  }

  /// ➕ Send Request
  Future<void> sendRequest(String userId) async {
    await _repository.sendRequest(userId);
  }

  /// 📩 Get Pending
  Future<List<Map<String, dynamic>>> getPending() async {
    return await _repository.getPendingRequests();
  }

  /// ✅ Accept
  Future<void> accept(String requestId) async {
    await _repository.acceptRequest(requestId);
    await loadContacts(); // refresh contacts after accept
  }
}