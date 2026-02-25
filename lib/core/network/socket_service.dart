import 'package:socket_io_client/socket_io_client.dart' as IO;
import '../storage/local_storage.dart';

class SocketService {
  static final SocketService _instance =
  SocketService._internal();

  factory SocketService() => _instance;

  SocketService._internal();

  IO.Socket? socket;

  Future<void> connect() async {
    final token = await LocalStorage.getAccessToken();

    socket = IO.io(
      "http://10.0.2.2:5001",
      IO.OptionBuilder()
          .setTransports(['websocket'])
          .disableAutoConnect()
          .setAuth({'token': token})
          .build(),
    );

    socket!.connect();
  }

  void disconnect() {
    socket?.disconnect();
  }

  void emit(String event, dynamic data) {
    socket?.emit(event, data);
  }

  void on(String event, Function(dynamic) callback) {
    socket?.on(event, callback);
  }
}