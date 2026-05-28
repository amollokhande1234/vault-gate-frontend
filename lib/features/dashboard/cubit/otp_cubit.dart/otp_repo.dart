import 'package:vault_guard/core/network/api_client.dart';

import '../../../api_response.dart';

class OtpRepository {
  final API apiClient;

  OtpRepository(this.apiClient);

  Future<ApiResponse> sendOtp(String email) async {
    final response = await apiClient.post('/otp/send', data: {'email': email});

    return ApiResponse.fromJson(response.data, null);
  }

  Future<ApiResponse> verifyOtp({
    required String email,
    required String otp,
  }) async {
    final response = await apiClient.post(
      '/otp/verify',
      data: {'email': email, 'otp': otp},
    );

    return ApiResponse.fromJson(response.data, null);
  }
}
