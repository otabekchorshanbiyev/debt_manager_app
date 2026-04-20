part of 'home_bloc.dart';

class HomeState {
  UIState? uiState;
  User? user;
  String? errorMessage;
  HomeState({this.uiState, this.user, this.errorMessage});

  HomeState copyWith({UIState? uiState, User? user, String? errorMessage}) {
    return HomeState(
      user: user ?? this.user,
      uiState: uiState ?? this.uiState,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
