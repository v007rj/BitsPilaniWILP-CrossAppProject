import 'package:flutter/material.dart';
import 'package:parse_server_sdk_flutter/parse_server_sdk_flutter.dart';
import 'screens/login_screen.dart';
import 'screens/task_list_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Back4App credentials
  // Get these from: Back4App Dashboard → App Settings → Security & Keys
  const keyApplicationId = 'gwKy7pdGebR5G42tYoLFvYIYfzocm5lie8XZ3K94';
  const keyJavaScriptKey = '91lub3q9Ya4nkVbENJdEyj61nx9GaLItYG6AdpsU';
  const keyParseServerUrl = 'https://parseapi.back4app.com';

  await Parse().initialize(
    keyApplicationId,
    keyParseServerUrl,
    clientKey: keyJavaScriptKey,
    autoSendSessionId: true,
    debug: true,
    clientCreator: ({
      required bool sendSessionId,
      securityContext,
    }) {
      final client = ParseHTTPClient(
        sendSessionId: sendSessionId,
      );
      client.additionalHeaders = {
        'X-Parse-JavaScript-Key': keyJavaScriptKey,
      };
      return client;
    },
  );

  runApp(const TaskManagerApp());
}

class TaskManagerApp extends StatelessWidget {
  const TaskManagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task Manager',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
        brightness: Brightness.light,
      ),
      home: FutureBuilder<bool>(
        future: _hasCurrentUser(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }
          if (snapshot.data == true) {
            return const TaskListScreen();
          }
          return const LoginScreen();
        },
      ),
    );
  }

  Future<bool> _hasCurrentUser() async {
    final currentUser = await ParseUser.currentUser() as ParseUser?;
    if (currentUser == null) return false;
    final response =
        await ParseUser.getCurrentUserFromServer(currentUser.sessionToken!);
    return response?.success ?? false;
  }
}
