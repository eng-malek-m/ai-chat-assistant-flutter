import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/theme/app_theme.dart';
import 'data/datasources/chat_local_datasource.dart';
import 'data/datasources/chat_remote_datasource.dart';
import 'data/repositories/chat_repository_impl.dart';
import 'presentation/blocs/chat/chat_bloc.dart';
import 'presentation/blocs/chat/chat_state.dart';
import 'presentation/pages/chat_page.dart';

class AIChatApp extends StatelessWidget {
  final ChatRepositoryImpl repository;

  const AIChatApp({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ChatBloc(repository: repository),
      child: BlocBuilder<ChatBloc, ChatState>(
        builder: (context, state) {
          return MaterialApp(
            title: 'AI Chat Assistant',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: state.isDarkMode ? ThemeMode.dark : ThemeMode.light,
            home: const ChatPage(),
          );
        },
      ),
    );
  }
}
