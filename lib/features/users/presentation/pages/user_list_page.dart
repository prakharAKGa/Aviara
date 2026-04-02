import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/user_bloc.dart';
import '../bloc/user_state.dart';
import '../widgets/user_card.dart';
import '../widgets/search_bar.dart';
import '../widgets/shimmer_loading.dart';
import '../widgets/error_widget.dart';
import 'user_detail_page.dart';
import '../controller/user_list_controller.dart';

class UserListPage extends StatefulWidget {
  const UserListPage({super.key});

  @override
  State<UserListPage> createState() => _UserListPageState();
}

class _UserListPageState extends State<UserListPage> {
  late UserListController _controller;

  @override
  void initState() {
    super.initState();
    _controller = UserListController(context);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Aviara Labs')),
      body: Column(
        children: [
          BlocBuilder<UserBloc, UserState>(
            builder: (context, state) {
              String query = '';
              if (state is UserLoaded) query = state.searchQuery;
              if (state is UserEmpty) query = state.searchQuery;

              return SearchBarWidget(
                onSearch: _controller.onSearch,
                initialValue: query,
              );
            },
          ),
          Expanded(
            child: BlocBuilder<UserBloc, UserState>(
              builder: (context, state) {
                return RefreshIndicator(
                  onRefresh: () async => _controller.onRefresh(),
                  child: _buildBody(context, state),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(BuildContext context, UserState state) {
    if (state is UserInitial || state is UserLoading) {
      return const SingleChildScrollView(child: ShimmerUserList());
    }

    if (state is UserError) {
      return ErrorRetryWidget(
        message: state.message,
        onRetry: _controller.onRetry,
        isNoInternet: state.isNoInternet,
      );
    }

    if (state is UserEmpty) {
      return _buildEmptyState(context);
    }

    if (state is UserLoaded) {
      return ListView.builder(
        controller: _controller.scrollController,
        itemCount: state.hasReachedMax
            ? state.pagedUsers.length
            : state.pagedUsers.length + 1,
        padding: const EdgeInsets.symmetric(vertical: 8),
        physics: const AlwaysScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          if (index >= state.pagedUsers.length) {
            return const Padding(
              padding: EdgeInsets.all(16.0),
              child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
            );
          }
          final user = state.pagedUsers[index];
          return UserCard(
            user: user,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => UserDetailPage(user: user),
              ),
            ),
          );
        },
      );
    }

    return const SizedBox.shrink();
  }

  Widget _buildEmptyState(BuildContext context) {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        SizedBox(height: MediaQuery.of(context).size.height * 0.2),
        const Icon(Icons.group_off, size: 80, color: Colors.grey),
        const SizedBox(height: 24),
        const Text(
          'No users found',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.grey,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 12),
        const Text(
          'Try adjusting your search query',
          style: TextStyle(color: Colors.grey),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
