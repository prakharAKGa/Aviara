import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/usecases/get_users.dart';
import 'user_event.dart';
import 'user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final GetUsers getUsers;
  static const int pageSize = 6;

  UserBloc({required this.getUsers}) : super(UserInitial()) {
    on<FetchUsersEvent>(_onFetchUsers);
    on<SearchUsersEvent>(_onSearchUsers);
    on<LoadMoreUsersEvent>(_onLoadMoreUsers);
  }

  Future<void> _onFetchUsers(
    FetchUsersEvent event,
    Emitter<UserState> emit,
  ) async {
    if (state is UserLoading && !event.isRefresh) return;

    emit(UserLoading());

    try {
      print('UserBloc: Fetching users...');
      final users = await getUsers();
      print('UserBloc: Fetched ${users.length} users');

      if (users.isEmpty) {
        emit(UserEmpty(allUsers: const [], searchQuery: ''));
      } else {
        final initialPagedUsers = users.take(pageSize).toList();
        emit(
          UserLoaded(
            allUsers: users,
            filteredUsers: users,
            pagedUsers: initialPagedUsers,
            searchQuery: '',
            currentPage: 1,
            hasReachedMax: users.length <= pageSize,
          ),
        );
      }
    } on Failure catch (failure) {
      print('UserBloc: Failure - ${failure.message}');
      emit(UserError(failure.message, isNoInternet: failure is NetworkFailure));
    } catch (e) {
      print('UserBloc: Unexpected error - $e');
      emit(const UserError('An unexpected error occurred'));
    }
  }

  void _onSearchUsers(SearchUsersEvent event, Emitter<UserState> emit) {
    List<UserEntity> allUsersToSearchIn = [];

    if (state is UserLoaded) {
      allUsersToSearchIn = (state as UserLoaded).allUsers;
    } else if (state is UserEmpty) {
      allUsersToSearchIn = (state as UserEmpty).allUsers;
    } else {
      return;
    }

    final query = event.query.trim().toLowerCase();
    
    // If query is empty, we restore the full list
    if (query.isEmpty) {
      final paged = allUsersToSearchIn.take(pageSize).toList();
      emit(
        UserLoaded(
          allUsers: allUsersToSearchIn,
          filteredUsers: allUsersToSearchIn,
          pagedUsers: paged,
          searchQuery: '',
          currentPage: 1,
          hasReachedMax: allUsersToSearchIn.length <= pageSize,
        ),
      );
      return;
    }

    final filtered = allUsersToSearchIn.where((user) {
      return user.name.toLowerCase().contains(query);
    }).toList();

    if (filtered.isEmpty) {
      emit(UserEmpty(allUsers: allUsersToSearchIn, searchQuery: event.query));
    } else {
      final paged = filtered.take(pageSize).toList();
      emit(
        UserLoaded(
          allUsers: allUsersToSearchIn,
          filteredUsers: filtered,
          pagedUsers: paged,
          searchQuery: event.query,
          currentPage: 1,
          hasReachedMax: filtered.length <= pageSize,
        ),
      );
    }
  }

  void _onLoadMoreUsers(LoadMoreUsersEvent event, Emitter<UserState> emit) {
    if (state is! UserLoaded) return;

    final currentState = state as UserLoaded;
    if (currentState.hasReachedMax) return;

    final nextPage = currentState.currentPage + 1;
    final startIndex = currentState.currentPage * pageSize;

    final moreUsers = currentState.filteredUsers
        .skip(startIndex)
        .take(pageSize)
        .toList();

    if (moreUsers.isEmpty) {
      emit(currentState.copyWith(hasReachedMax: true));
    } else {
      emit(
        currentState.copyWith(
          pagedUsers: List.of(currentState.pagedUsers)..addAll(moreUsers),
          currentPage: nextPage,
          hasReachedMax:
              currentState.pagedUsers.length + moreUsers.length >=
              currentState.filteredUsers.length,
        ),
      );
    }
  }
}
