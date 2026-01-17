import 'package:course_craft_ai_client/course_craft_ai_client.dart';
import 'package:course_craft_ai_flutter/features/authentication/screens/register_screen.dart';
import 'package:flutter/foundation.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';

import 'shared/config/app_config.dart';

late final Client client;

late String serverUrl;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  const envUrl = String.fromEnvironment('SERVER_URL');
  final config = await AppConfig.loadConfig();

  String serverUrl;

  if (kIsWeb) {
    serverUrl = envUrl.isNotEmpty
        ? envUrl
        : config.apiUrl ?? 'http://localhost:8080/';
  } else {
    final prefs = await SharedPreferences.getInstance();
    final storedUrl = prefs.getString('server_url');

    serverUrl = storedUrl ??
        (envUrl.isNotEmpty
            ? envUrl
            : config.apiUrl ?? 'http://localhost:8080/');
  }

  client = Client(serverUrl)
    ..connectivityMonitor = FlutterConnectivityMonitor()
    ..authSessionManager = FlutterAuthSessionManager();

  client.auth.initialize();

  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Course Craft AI',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MyHomePage(title: 'Course Craft AI'),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text(title,style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),))),
      body: const RegisterScreen(),
    );
  }
}
