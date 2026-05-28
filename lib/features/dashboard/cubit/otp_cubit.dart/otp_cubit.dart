import 'package:flutter_bloc/flutter_bloc.dart';

import 'otp_repo.dart';
import 'otp_state.dart';

class OtpCubit extends Cubit<OtpState> {
  final OtpRepository repository;

  OtpCubit(this.repository) : super(OtpInitial());

  Future<void> sendOtp(String email) async {
    try {
      emit(OtpLoading());

      final result = await repository.sendOtp(email);

      if (result.success) {
        emit(OtpSent(result.message ?? 'OTP sent successfully'));
      } else {
        emit(OtpFailure(result.message ?? 'Failed to send OTP'));
      }
    } catch (e) {
      emit(OtpFailure(e.toString()));
    }
  }

  Future<void> verifyOtp({required String email, required String otp}) async {
    try {
      emit(OtpLoading());

      final result = await repository.verifyOtp(email: email, otp: otp);

      if (result.success) {
        emit(OtpVerified(result.message ?? 'OTP verified'));
      } else {
        emit(OtpFailure(result.message ?? 'Invalid OTP'));
      }
    } catch (e) {
      emit(OtpFailure(e.toString()));
    }
  }

  void reset() {
    emit(OtpInitial());
  }
}
