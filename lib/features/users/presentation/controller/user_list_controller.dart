import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/user_bloc.dart';
import '../bloc/user_event.dart';

class UserListController {
  final BuildContext context;
  final ScrollController scrollController = ScrollController();

  UserListController(this.context) {
    scrollController.addListener(_onScroll);
    init();
  }

  void init() {
    context.read<UserBloc>().add(const FetchUsersEvent());
  }

  void dispose() {
    scrollController.dispose();
  }

  void _onScroll() {
    if (_isBottom) {
      context.read<UserBloc>().add(LoadMoreUsersEvent());
    }
  }

  bool get _isBottom {
    if (!scrollController.hasClients) return false;
    final maxScroll = scrollController.position.maxScrollExtent;
    final currentScroll = scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  void onSearch(String query) {
    context.read<UserBloc>().add(SearchUsersEvent(query));
  }

  void onRefresh() {
    context.read<UserBloc>().add(const FetchUsersEvent(isRefresh: true));
  }

  void onRetry() {
    context.read<UserBloc>().add(const FetchUsersEvent());
  }
}
