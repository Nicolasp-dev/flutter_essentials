import 'package:flutter/material.dart';
import 'package:flutter_essentials/config/theme/app_theme.dart';
import 'package:flutter_essentials/presentation/providers/chat_provider/chat_provider.dart';
import 'package:flutter_essentials/presentation/screens/chat/chat_screen.dart';
import 'package:provider/provider.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => ChatProvider())],
      child: MaterialApp(
        title: 'Flutter Essentials',
        debugShowCheckedModeBanner: false,
        theme: AppTheme(selectedColor: 1).theme(),
        home: const ChatScreen(),
      ),
    );
  }
}
