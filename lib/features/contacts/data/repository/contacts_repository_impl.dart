// import '../datasource/contacts_remote_datasource.dart';
// import '../models/contact_model.dart';
//
// class ContactsRepositoryImpl {
//   final ContactsRemoteDataSource _remote;
//
//   ContactsRepositoryImpl(this._remote);
//
//   Future<List<ContactModel>> getContacts() {
//     return _remote.getContacts();
//   }
// }
import '../datasource/contacts_remote_datasource.dart';
import '../models/contact_model.dart';

class ContactsRepositoryImpl {
  final ContactsRemoteDataSource _remote;

  ContactsRepositoryImpl(this._remote);

  Future<List<ContactModel>> getContacts() {
    return _remote.getContacts();
  }

  Future<List<ContactModel>> searchUsers(String query) {
    return _remote.searchUsers(query);
  }

  Future<void> sendRequest(String userId) {
    return _remote.sendRequest(userId);
  }

  Future<List<Map<String, dynamic>>> getPendingRequests() {
    return _remote.getPendingRequests();
  }

  Future<void> acceptRequest(String requestId) {
    return _remote.acceptRequest(requestId);
  }
}