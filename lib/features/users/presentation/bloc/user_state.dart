import 'package:equatable/equatable.dart';
import '../../domain/entities/user_entity.dart';

abstract class UserState extends Equatable {
  const UserState();

  @override
  List<Object?> get props => [];
}

class UserInitial extends UserState {}

class UserLoading extends UserState {}

class UserLoaded extends UserState {
  final List<UserEntity> allUsers;
  final List<UserEntity> filteredUsers;
  final List<UserEntity> pagedUsers;
  final String searchQuery;
  final int currentPage;
  final bool hasReachedMax;

  const UserLoaded({
    required this.allUsers,
    required this.filteredUsers,
    required this.pagedUsers,
    required this.searchQuery,
    required this.currentPage,
    required this.hasReachedMax,
  });

  UserLoaded copyWith({
    List<UserEntity>? allUsers,
    List<UserEntity>? filteredUsers,
    List<UserEntity>? pagedUsers,
    String? searchQuery,
    int? currentPage,
    bool? hasReachedMax,
  }) {
    return UserLoaded(
      allUsers: allUsers ?? this.allUsers,
      filteredUsers: filteredUsers ?? this.filteredUsers,
      pagedUsers: pagedUsers ?? this.pagedUsers,
      searchQuery: searchQuery ?? this.searchQuery,
      currentPage: currentPage ?? this.currentPage,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
    );
  }

  @override
  List<Object?> get props => [
        allUsers,
        filteredUsers,
        pagedUsers,
        searchQuery,
        currentPage,
        hasReachedMax,
      ];
}

class UserError extends UserState {
  final String message;
  final bool isNoInternet;

  const UserError(this.message, {this.isNoInternet = false});

  @override
  List<Object?> get props => [message, isNoInternet];
}

class UserEmpty extends UserState {
  final List<UserEntity> allUsers;
  final String searchQuery;

  const UserEmpty({required this.allUsers, required this.searchQuery});

  @override
  List<Object?> get props => [allUsers, searchQuery];
}
