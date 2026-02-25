// import 'package:dio/dio.dart';
// import '../../../../core/network/dio_client.dart';
// import '../models/contact_model.dart';
//
// class ContactsRemoteDataSource {
//   final Dio _dio = DioClient.instance;
//
//   Future<List<ContactModel>> getContacts() async {
//     final response = await _dio.get("/requests/contacts");
//
//     final List contactsJson = response.data["data"]["contacts"];
//
//     return contactsJson
//         .map((json) => ContactModel.fromJson(json))
//         .toList();
//   }
// }
import 'package:chatapp/core/storage/local_storage.dart';
import 'package:dio/dio.dart';
import '../../../../core/network/dio_client.dart';
import '../models/contact_model.dart';

class ContactsRemoteDataSource {
  final Dio _dio = DioClient.instance;

  /// 🔹 Get Accepted Contacts
  // Future<List<ContactModel>> getContacts() async {
  //   final response = await _dio.get("/requests/contacts");
  //
  //   final List contactsJson =
  //   response.data["data"]["contacts"];
  //
  //   return contactsJson
  //       .map((json) => ContactModel.fromJson(json))
  //       .toList();
  // }

  // Future<List<ContactModel>> getContacts() async {
  //   final response = await _dio.get("/requests/contacts");
  //
  //   final List requests =
  //   response.data["data"]["contacts"];
  //
  //   return requests.map((req) {
  //     // If current user sent request → contact is "to"
  //     // If current user received request → contact is "from"
  //
  //     final userJson = req["from"] is Map
  //         ? req["from"]
  //         : req["to"];
  //
  //     return ContactModel.fromJson(userJson);
  //   }).toList();
  // }

  Future<List<ContactModel>> getContacts() async {
    final response = await _dio.get("/requests/contacts");

    final List requests =
    response.data["data"]["contacts"];

    final currentUserId =
    await LocalStorage.getUserId();

    return requests.map((req) {
      final from = req["from"];
      final to = req["to"];

      final otherUser =
      from["_id"] == currentUserId ? to : from;

      return ContactModel.fromJson(otherUser);
    }).toList();
  }
  /// 🔍 Search Users
  Future<List<ContactModel>> searchUsers(String query) async {
    final response =
    await _dio.get("/users/search?q=$query");

    final List usersJson =
    response.data["data"]["users"];

    return usersJson
        .map((json) => ContactModel.fromJson(json))
        .toList();
  }

  /// ➕ Send Request
  Future<void> sendRequest(String userId) async {
    await _dio.post(
      "/requests/send",
      data: {"toUserId": userId},
    );
  }

  /// 📩 Get Pending Requests
  // Future<List<Map<String, dynamic>>> getPendingRequests() async {
  //   final response = await _dio.get("/requests/pending");
  //
  //   return List<Map<String, dynamic>>.from(
  //     response.data["data"]["requests"],
  //   );
  // }

  Future<List<Map<String, dynamic>>> getPendingRequests() async {
    final response = await _dio.get("/requests/pending");

    print("PENDING RAW RESPONSE: ${response.data}");

    return List<Map<String, dynamic>>.from(
        response.data["data"]["requests"]);
  }

  /// ✅ Accept Request
  Future<void> acceptRequest(String requestId) async {
    await _dio.put("/requests/accept/$requestId");
  }
}