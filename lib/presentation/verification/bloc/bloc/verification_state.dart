part of 'verification_bloc.dart';

class VerificationState {
  UIState? uiState;
  String? errorMessage;
  VerificationState({this.uiState, this.errorMessage});

  VerificationState copyWith({UIState? uiState, String? errorMessage}) {
    return VerificationState(
      uiState: uiState ?? this.uiState,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
