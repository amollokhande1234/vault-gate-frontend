import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vault_guard/features/auth/cubit/login_response_model.dart';

import 'user_repo.dart';
import 'user_state.dart';

class UserCubit extends Cubit<UserState> {
  final UserRepository repository;

  UserCubit({required this.repository}) : super(UserInitial());

  Future<void> getAllUsers() async {
    emit(UserLoading());

    try {
      final users = await repository.getAllUsers();

      emit(UserLoaded(users));
    } catch (e) {
      emit(UserFailure(e.toString()));
    }
  }

  Future<void> getUserById(String userId) async {
    emit(UserLoading());

    try {
      final users = await repository.getUserById(userId);

      emit(UserFetch(users));
    } catch (e) {
      emit(UserFailure(e.toString()));
    }
  }
}
