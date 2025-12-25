import 'package:dio/dio.dart';
import 'connection_response.dart';
import 'connection_status.dart';

class ConnectionRepository {
  final Dio _httpClient;
  static const String _endpointUrl = 'https://dummyjson.com/auth/login';

  ConnectionRepository(this._httpClient);

  // Function signature changed to return the sealed class
  Future<ConnectionStatus> establishConnection(String user, String pass) async {
    try {
      final payload = {
        'username': user,
        'password': pass,
      };

      final httpResponse = await _httpClient.post(
        _endpointUrl,
        data: payload,
      );

      // Success: Status 200
      if (httpResponse.statusCode == 200) {
        final connectionData = ConnectionResponse.fromMap(httpResponse.data);
        print('LOG: Connection established for identifier: ${connectionData.userIdentifier}');
        return ConnectionSuccess(connectionData);
      }

      // Should not happen with Dio, but good practice
      return ConnectionFailure('LOG: Unexpected successful response status: ${httpResponse.statusCode}');

    } on DioException catch (e) {
      // Failure: Handle Dio-specific errors
      
      if (e.response != null) {
        // Server responded with an error status (e.g., 400, 401)
        final errorMap = e.response!.data;
        String errorMessage = 'LOG: Connection failed due to server error.';

        if (errorMap is Map && errorMap.containsKey('message')) {
          errorMessage = errorMap['message'];
        } else if (e.response!.statusCode != null) {
          errorMessage = 'LOG: Server returned status code ${e.response!.statusCode}';
        }
        
        print('LOG: Connection Failure (Server): $errorMessage');
        return ConnectionFailure(errorMessage);
      } else {
        // Network or request setup error
        String networkError = 'LOG: Network connection issue or request failed.';
        print('LOG: Connection Failure (Network): $networkError');
        return ConnectionFailure(networkError);
      }
    } catch (e) {
      // Catch all other unexpected errors
      print('LOG: An unexpected error occurred: $e');
      return ConnectionFailure('LOG: An unexpected system error occurred.');
    }
  }
}
