import 'package:flutter_bloc/flutter_bloc.dart';

import '../di/service_locator.dart';
import '../../features/users/presentation/bloc/user_bloc.dart';
import '../../features/users/presentation/bloc/user_event.dart';

class AppProviders {
  AppProviders._();

  static List<BlocProvider> providers = [
    BlocProvider<UserBloc>(
      create: (_) => serviceLocator.userBloc..add(const FetchUsersEvent()),
    ),
  ];
}
