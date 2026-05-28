import '../../../auth/cubit/login_response_model.dart';

abstract class UserState {}

class UserInitial extends UserState {}

class UserLoading extends UserState {}

class UserLoaded extends UserState {
  final List<UserModel> users;

  UserLoaded(this.users);
}

class UserFetch extends UserState {
  UserModel user;
  UserFetch(this.user);
}

class UserFailure extends UserState {
  final String error;

  UserFailure(this.error);
}
