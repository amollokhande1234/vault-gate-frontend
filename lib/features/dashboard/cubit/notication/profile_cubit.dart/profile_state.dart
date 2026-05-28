import 'package:vault_guard/features/dashboard/cubit/notication/profile_cubit.dart/profile_model.dart';

abstract class ProfileState {
  const ProfileState();
}

class ProfileInitial extends ProfileState {
  const ProfileInitial();
}

class ProfileLoading extends ProfileState {
  const ProfileLoading();
}

class ProfileLoaded extends ProfileState {
  final ProfileModel profile;

  const ProfileLoaded(this.profile);
}

class ProfileUpdated extends ProfileState {
  final ProfileModel profile;
  final String message;

  const ProfileUpdated(this.profile, this.message);
}

class ProfileDeleted extends ProfileState {
  final String message;

  const ProfileDeleted(this.message);
}

class ProfileFailure extends ProfileState {
  final String error;

  const ProfileFailure(this.error);
}
