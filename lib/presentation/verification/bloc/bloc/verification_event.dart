part of 'verification_bloc.dart';

class VerificationEvent {}

class VerifyOTPEvent extends VerificationEvent {
  final String phoneNumber;
  final String otp;

  VerifyOTPEvent({required this.phoneNumber, required this.otp});
}
