import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/provider/app_providers.dart';
import 'core/theme/app_theme.dart';
import 'features/users/presentation/pages/user_list_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: AppProviders.providers,
      child: MaterialApp(
        title: 'Aviara Labs',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,

        home: const UserListPage(),
      ),
    );
  }
}
