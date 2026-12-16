import 'package:flutter/material.dart';
import 'package:my_app_client/my_app_client.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';
import 'screens/study_home.dart';
import 'theme/app_theme.dart';

late final Client client;

Future<void> initializeClient() async {
  client = Client('https://study-buddy-alvi.api.serverpod.space/');
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Study Buddy',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark(),
      home: StudyHome(
        onAsk: (text) async {
          final answer = await client.study.ask(text);
          return answer;
        },
      ),
    );
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const MyApp());
}
