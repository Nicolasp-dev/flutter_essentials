import 'package:flutter/material.dart';
import 'package:flutter_essentials/config/theme/app_theme.dart';
import 'package:flutter_essentials/infrastructure/datasources/local_video_datasource_impl.dart';
import 'package:flutter_essentials/infrastructure/datasources/yes_no_api_datasource_impl.dart';
import 'package:flutter_essentials/infrastructure/repositories/video_post_repository_impl.dart';
import 'package:flutter_essentials/infrastructure/repositories/chat_repository_impl.dart';
import 'package:flutter_essentials/presentation/providers/chat_provider/chat_provider.dart';
import 'package:flutter_essentials/presentation/providers/discover_provider/discover_provider.dart';
import 'package:flutter_essentials/presentation/screens/chat/chat_screen.dart';
import 'package:flutter_essentials/presentation/screens/discover/discover_screen.dart';
import 'package:provider/provider.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final videoPostRepositoryImpl = VideoPostRepositoryImpl(
    videoPostDatasource: LocalVideoDatasourceImpl(),
  );

  final chatRepositoryImpl = ChatRepositoryImpl(
    chatDatasource: YesNoApiDatasourceImpl()
  );

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ChatProvider(
          chatRepository: chatRepositoryImpl
        )),
        ChangeNotifierProvider(
          lazy: false,
          create: (_) =>
              DiscoverProvider(videoPostRepository: videoPostRepositoryImpl)
                ..loadNextPage(),
        ),
      ],
      child: MaterialApp(
        title: 'Flutter Essentials',
        debugShowCheckedModeBanner: false,
        theme: AppTheme(selectedColor: 1).theme(),
        home: const ChatScreen(),
      ),
    );
  }
}
