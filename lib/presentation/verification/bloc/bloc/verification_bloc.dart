import 'package:bloc/bloc.dart';
import 'package:debt_manager_app/app/enum/ui_state.dart';
import 'package:debt_manager_app/data/request/login_request.dart';
import 'package:debt_manager_app/domain/auth_repository.dart';
import 'package:debt_manager_app/domain/impl/auth_repository_impl.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:meta/meta.dart';

part 'verification_event.dart';
part 'verification_state.dart';

class VerificationBloc extends Bloc<VerificationEvent, VerificationState> {
  VerificationBloc() : super(VerificationState()) {
    AuthRepository authRepository =
        AuthRepositoryImpl(); // You should inject this via constructor for better testability
    on<VerifyOTPEvent>((event, emit) async {
      emit(state.copyWith(uiState: UIState.loading));
      try {
        var phoneNumber = "+998" + event.phoneNumber;

        var response = await authRepository.logIn(
          LoginRequest(phoneNumber: phoneNumber, password: event.otp),
        );
        if (response.accessToken.isNotEmpty) {
          emit(state.copyWith(uiState: UIState.success));
        } else {
          emit(
            state.copyWith(
              uiState: UIState.error,
              errorMessage: 'verification_failed'.tr(),
            ),
          );
        }
      } catch (e) {
        emit(
          state.copyWith(uiState: UIState.error, errorMessage: e.toString()),
        );
      }
    });
  }
}
