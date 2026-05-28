import 'package:equatable/equatable.dart';

abstract class OtpState extends Equatable {
  const OtpState();

  @override
  List<Object?> get props => [];
}

class OtpInitial extends OtpState {}

class OtpLoading extends OtpState {}

class OtpSent extends OtpState {
  final String message;

  const OtpSent(this.message);

  @override
  List<Object?> get props => [message];
}

class OtpVerified extends OtpState {
  final String message;

  const OtpVerified(this.message);

  @override
  List<Object?> get props => [message];
}

class OtpFailure extends OtpState {
  final String error;

  const OtpFailure(this.error);

  @override
  List<Object?> get props => [error];
}
