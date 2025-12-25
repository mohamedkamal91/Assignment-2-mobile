import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'connection_repository.dart';
import 'connection_status.dart';

void main() {
  runApp(const SecureApp());
}

class SecureApp extends StatelessWidget {
  const SecureApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Secure Connect Demo',
      home: Scaffold(
        appBar: AppBar(title: const Text('Secure Connectivity Demo')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Connectivity Module: Check the console for results.'),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _executeConnectivityTests,
                child: const Text('Run Connectivity Tests'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Future<void> _executeConnectivityTests() async {
  final dioClient = Dio();
  final connectionRepo = ConnectionRepository(dioClient);

  // --- Test 1: Valid Credentials ---
  print('--- Connectivity Test 1: Valid Connection (emilys/emilyspass) ---');
  ConnectionStatus validStatus = await connectionRepo.establishConnection('emilys', 'emilyspass');

  switch (validStatus) {
    case ConnectionSuccess success:
      print('RESULT: SUCCESS! Welcome, ${success.response.fullName}. Token: ${success.response.token.substring(0, 10)}...');
      // Success logic here
    case ConnectionFailure failure:
      print('RESULT: FAILURE! Reason: ${failure.message}');
      // Failure logic here
  }

  print('\n' + '=' * 50 + '\n');

  // --- Test 2: Invalid Credentials ---
  print('--- Connectivity Test 2: Invalid Connection (bad_user/bad_pass) ---');
  ConnectionStatus invalidStatus = await connectionRepo.establishConnection('bad_user', 'bad_pass');

  switch (invalidStatus) {
    case ConnectionSuccess success:
      print('RESULT: SUCCESS! (Should not happen)');
    case ConnectionFailure failure:
      print('RESULT: FAILURE! Reason: ${failure.message}');
      // Failure logic here
  }
}
