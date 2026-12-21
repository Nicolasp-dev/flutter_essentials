import 'package:flutter/material.dart';
import 'package:flutter_essentials/config/router/app_router.dart';
import 'package:flutter_essentials/infrastructure/datasources/local_video_datasource_impl.dart';
import 'package:flutter_essentials/infrastructure/datasources/yes_no_api_datasource_impl.dart';
import 'package:flutter_essentials/infrastructure/repositories/video_post_repository_impl.dart';
import 'package:flutter_essentials/infrastructure/repositories/chat_repository_impl.dart';
import 'package:flutter_essentials/presentation/providers/chat_provider/chat_provider.dart';
import 'package:flutter_essentials/presentation/providers/discover_provider/discover_provider.dart';
import 'package:flutter_essentials/presentation/providers/theme/theme_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  MyApp({super.key});

  final videoPostRepositoryImpl = VideoPostRepositoryImpl(
    videoPostDatasource: LocalVideoDatasourceImpl(),
  );

  final chatRepositoryImpl = ChatRepositoryImpl(
    chatDatasource: YesNoApiDatasourceImpl(),
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appTheme = ref.watch(themeNotifierProvider);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ChatProvider(chatRepository: chatRepositoryImpl),
        ),
        ChangeNotifierProvider(
          lazy: false,
          create: (_) =>
              DiscoverProvider(videoPostRepository: videoPostRepositoryImpl)
                ..loadNextPage(),
        ),
      ],
      child: MaterialApp.router(
        routerConfig: appRouter,
        title: 'Flutter Essentials',
        debugShowCheckedModeBanner: false,
        theme: appTheme.theme(),
      ),
    );
  }
}
