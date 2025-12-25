import 'connection_response.dart';

// Using a more functional approach with a sealed class (or similar pattern)
sealed class ConnectionStatus {}

class ConnectionSuccess extends ConnectionStatus {
  final ConnectionResponse response;
  ConnectionSuccess(this.response);
}

class ConnectionFailure extends ConnectionStatus {
  final String message;
  ConnectionFailure(this.message);
}
