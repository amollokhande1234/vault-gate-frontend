// // import 'package:flutter_bloc/flutter_bloc.dart';
// // import 'package:vault_guard/features/dashboard/cubit/profile_cubit.dart/profile_repo.dart';
// // import 'package:vault_guard/features/dashboard/cubit/profile_cubit.dart/profile_state.dart';

// // class ProfileCubit extends Cubit<ProfileState> {
// //   final ProfileRepository repository;

// //   ProfileCubit(this.repository) : super(const ProfileInitial());

// //   Future<void> getProfile() async {
// //     try {
// //       emit(const ProfileLoading());

// //       final profile = await repository.getProfile();

// //       emit(ProfileLoaded(profile));
// //     } catch (e) {
// //       emit(ProfileFailure(e.toString()));
// //     }
// //   }

// //   Future<void> updateProfile({
// //     required String username,
// //     required String email,
// //   }) async {
// //     try {
// //       emit(ProfileLoading());

// //       final profile = await repository.updateProfile(
// //         username: username,
// //         email: email,
// //       );

// //       emit(ProfileUpdated(profile, "Profile updated successfully"));
// //     } catch (e) {
// //       emit(ProfileFailure(e.toString()));
// //     }
// //   }

// //   Future<void> deleteAccount() async {
// //     try {
// //       emit(const ProfileLoading());

// //       final message = await repository.deleteProfile();

// //       emit(ProfileDeleted(message));
// //     } catch (e) {
// //       emit(ProfileFailure(e.toString()));
// //     }
// //   }
// // }

// import 'dart:io';

// import 'package:flutter_bloc/flutter_bloc.dart';

// import 'profile_repo.dart';
// import 'profile_state.dart';

// class ProfileCubit extends Cubit<ProfileState> {
//   final ProfileRepository repository;

//   ProfileCubit(this.repository) : super(const ProfileInitial());

//   // ==========================================
//   // GET PROFILE
//   // ==========================================

//   Future<void> getProfile({bool showLoader = true}) async {
//     try {
//       if (showLoader) {
//         emit(const ProfileLoading());
//       }

//       final profile = await repository.getProfile();

//       emit(ProfileLoaded(profile));
//     } catch (e) {
//       emit(ProfileFailure(e.toString().replaceAll("Exception:", "")));
//     }
//   }

//   // ==========================================
//   // UPDATE PROFILE
//   // ==========================================

//   // Future<void> updateProfile({
//   //   required String username,
//   //   required String email,
//   // }) async {
//   //   try {
//   //     final currentState = state;

//   //     // KEEP OLD UI WHILE UPDATING
//   //     if (currentState is ProfileLoaded) {
//   //       emit(ProfileLoaded(currentState.profile));
//   //     }

//   //     final updatedProfile = await repository.updateProfile(
//   //       username: username,
//   //       email: email,
//   //     );

//   //     emit(ProfileUpdated(updatedProfile, "Profile updated successfully"));

//   //     // AUTO REFRESH PROFILE
//   //     emit(ProfileLoaded(updatedProfile));
//   //   } catch (e) {
//   //     emit(ProfileFailure(e.toString().replaceAll("Exception:", "")));
//   //   }
//   // }

//   Future<void> updateProfile({
//     required String username,
//     required String email,
//     File? profileImage,
//   }) async {
//     try {
//       emit(ProfileLoading());

//       final profile = await repository.updateProfile(
//         username: username,
//         email: email,
//         profileImage: profileImage,
//       );

//       emit(ProfileUpdated(profile, "Profile updated successfully"));
//     } catch (e) {
//       emit(ProfileFailure(e.toString()));
//     }
//   }

//   // ==========================================
//   // DELETE ACCOUNT
//   // ==========================================

//   Future<void> deleteAccount() async {
//     try {
//       emit(const ProfileLoading());

//       final message = await repository.deleteProfile();

//       emit(ProfileDeleted(message));
//     } catch (e) {
//       emit(ProfileFailure(e.toString().replaceAll("Exception:", "")));
//     }
//   }
// }

import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'profile_repo.dart';
import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final ProfileRepository repository;

  ProfileCubit(this.repository) : super(const ProfileInitial());

  // ================= GET PROFILE =================
  Future<void> getProfile({bool showLoader = true}) async {
    try {
      if (showLoader) emit(const ProfileLoading());

      final profile = await repository.getProfile();

      emit(ProfileLoaded(profile));
    } catch (e) {
      emit(ProfileFailure(e.toString().replaceAll("Exception:", "")));
    }
  }

  // ================= UPDATE PROFILE =================
  // ================= UPDATE PROFILE (FULL) =================
  Future<void> updateProfile({
    required String username,
    required String email,
    String? phone,
    String? bio,
    File? profileImage,
  }) async {
    try {
      final currentState = state;

      if (currentState is ProfileLoaded) {
        emit(ProfileLoaded(currentState.profile));
      }

      final updated = await repository.updateProfile(
        username: username,
        email: email,
        phone: phone,
        bio: bio,
        profileImage: profileImage,
      );

      emit(ProfileUpdated(updated, "Profile updated successfully"));

      emit(ProfileLoaded(updated));
    } catch (e) {
      emit(ProfileFailure(e.toString().replaceAll("Exception:", "")));
    }
  }

  // ================= DELETE ACCOUNT =================
  Future<void> deleteAccount() async {
    try {
      emit(const ProfileLoading());

      final message = await repository.deleteProfile();

      emit(ProfileDeleted(message));
    } catch (e) {
      emit(ProfileFailure(e.toString().replaceAll("Exception:", "")));
    }
  }
}
