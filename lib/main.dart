import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/tale_provider.dart';
import 'screens/tale_list_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => TaleProvider()..loadTales(),
      child: const FairyTaleApp(),
    ),
  );
}

class FairyTaleApp extends StatelessWidget {
  const FairyTaleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fairy Tale Manager',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.pinkAccent),
        useMaterial3: true,
        fontFamily: 'Kanit',
      ),
      home: const TaleListScreen(),
    );
  }
}
