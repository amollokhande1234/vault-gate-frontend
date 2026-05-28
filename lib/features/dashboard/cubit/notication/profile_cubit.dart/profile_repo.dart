import 'dart:io';
import 'package:dio/dio.dart';
import 'package:vault_guard/core/network/api_client.dart';
import 'profile_model.dart';

class ProfileRepository {
  final API api;

  ProfileRepository(this.api);

  // ================= GET PROFILE =================
  Future<ProfileModel> getProfile() async {
    try {
      final response = await api.get('/users/profile/me'); // ✅ FIXED

      return ProfileModel.fromJson(response.data['data']);
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? 'Failed to fetch profile');
    } catch (e) {
      throw Exception('Something went wrong: $e');
    }
  }

  // ================= UPDATE PROFILE =================
  // ================= UPDATE PROFILE =================
  Future<ProfileModel> updateProfile({
    required String username,
    required String email,
    String? phone,
    String? bio,
    File? profileImage,
  }) async {
    try {
      final formData = FormData.fromMap({
        "username": username,
        "email": email,

        if (phone != null) "phone": phone,
        if (bio != null) "bio": bio,

        if (profileImage != null)
          "profileImage": await MultipartFile.fromFile(
            profileImage.path,
            filename: profileImage.path.split('/').last,
          ),
      });

      final response = await api.put(
        '/users/update',
        data: formData,
        options: Options(contentType: 'multipart/form-data'),
      );

      final data = response.data;

      if (data == null || data['data'] == null) {
        throw Exception("Invalid update response");
      }

      return ProfileModel.fromJson(data['data']);
    } on DioException catch (e) {
      throw Exception(
        e.response?.data['message'] ?? 'Failed to update profile',
      );
    } catch (e) {
      throw Exception('Something went wrong: $e');
    }
  }

  // ================= DELETE PROFILE =================
  Future<String> deleteProfile() async {
    try {
      final response = await api.delete('/users/delete'); // ✅ correct

      return response.data['message'] ?? "Deleted";
    } on DioException catch (e) {
      throw Exception(
        e.response?.data['message'] ?? 'Failed to delete account',
      );
    } catch (e) {
      throw Exception('Something went wrong: $e');
    }
  }
}
