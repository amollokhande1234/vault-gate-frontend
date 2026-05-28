import 'package:dio/dio.dart';
import '../../../../../core/network/api_client.dart';

import '../../../api_response.dart';
import 'vault_model.dart';

class VaultRepository {
  final API apiClient;

  VaultRepository({required this.apiClient});

  // GET ALL VAULTS
  Future<ApiResponse<List<VaultModel>>> getMyVaults() async {
    try {
      final response = await apiClient.get('/vault/my-vaults');

      if (response.statusCode == 200) {
        final List<dynamic> vaultList = response.data['data'] ?? [];
        final vaults = vaultList
            .map((vault) => VaultModel.fromJson(vault as Map<String, dynamic>))
            .toList();

        return ApiResponse(
          success: true,
          message: 'Vaults fetched successfully',
          data: vaults,
        );
      }

      return ApiResponse(
        success: false,
        message: response.data['message'] ?? 'Failed to fetch vaults',
      );
    } on DioException catch (e) {
      return ApiResponse(
        success: false,
        message: e.response?.data['message'] ?? 'Something went wrong',
      );
    }
  }

  // GET SINGLE VAULT
  Future<ApiResponse<VaultModel>> getSingleVault(String vaultId) async {
    try {
      final response = await apiClient.get('/vault/$vaultId');

      final data = response.data['data'];

      final vaultJson = (data is List) ? data.first : data;

      final vault = VaultModel.fromJson(vaultJson);

      return ApiResponse(
        success: true,
        message: response.data['message'] ?? 'Vault fetched successfully',
        data: vault,
      );
    } on DioException catch (e) {
      final res = e.response?.data;

      // 🔥 IMPORTANT: even if locked, we still return vault data
      if (res != null && res['data'] != null) {
        final vaultJson = (res['data'] is List)
            ? res['data'].first
            : res['data'];

        return ApiResponse<VaultModel>(
          success: false,
          message: res['message'] ?? 'Vault is locked',
          data: VaultModel.fromJson(vaultJson),
        );
      }

      return ApiResponse<VaultModel>(
        success: false,
        message: e.message ?? 'Something went wrong',
      );
    }
  }

  // CREATE VAULT
  Future<ApiResponse<VaultModel>> createVault({
    required String title,
    required String? description,
    required String vaultType,
    required String? unlockMethod,
    required DateTime unlockDate,
    required List<String> filePaths,
    String? nomineeUserId,
    double? latitude,
    double? longitude,
    int? radiusInMeters,
  }) async {
    try {
      final formData = FormData();

      formData.fields.addAll([
        MapEntry('title', title),
        MapEntry('vaultType', vaultType),
        MapEntry('unlockDate', unlockDate.toIso8601String()),
        if (nomineeUserId != null) MapEntry('nomineeUserId', nomineeUserId),
        if (description != null) MapEntry('description', description),
        if (unlockMethod != null) MapEntry('unlockMethod', unlockMethod),
        if (nomineeUserId != null) MapEntry('nominee', nomineeUserId),
        if (latitude != null) MapEntry('latitude', latitude.toString()),
        if (longitude != null) MapEntry('longitude', longitude.toString()),
        if (radiusInMeters != null)
          MapEntry('radiusInMeters', radiusInMeters.toString()),
      ]);

      for (String filePath in filePaths) {
        formData.files.add(
          MapEntry('files', await MultipartFile.fromFile(filePath)),
        );
      }

      final response = await apiClient.post('/vault/create', data: formData);

      if (response.statusCode == 201) {
        final vault = VaultModel.fromJson(
          response.data['data'] as Map<String, dynamic>,
        );

        return ApiResponse(
          success: true,
          message: response.data['message'] ?? 'Vault created successfully',
          data: vault,
        );
      }

      return ApiResponse(
        success: false,
        message: response.data['message'] ?? 'Failed to create vault',
      );
    } on DioException catch (e) {
      return ApiResponse(
        success: false,
        message: e.response?.data['message'] ?? 'Something went wrong',
      );
    }
  }

  // UPDATE VAULT
  Future<ApiResponse<VaultModel>> updateVault({
    required String vaultId,
    required String title,
    required String? description,
    required String vaultType,
    required String? unlockMethod,
    required DateTime unlockDate,
    String? nomineeUserId,
    double? latitude,
    double? longitude,
    int? radiusInMeters,
  }) async {
    try {
      final data = {
        'title': title,
        'vaultType': vaultType,
        'unlockDate': unlockDate.toIso8601String(),
        if (description != null) 'description': description,
        if (unlockMethod != null) 'unlockMethod': unlockMethod,
        if (nomineeUserId != null) 'nomineeUserId': nomineeUserId,
        if (latitude != null) 'latitude': latitude,
        if (longitude != null) 'longitude': longitude,
        if (radiusInMeters != null) 'radiusInMeters': radiusInMeters,
      };

      final response = await apiClient.put(
        '/vault/update/$vaultId',
        data: data,
      );

      if (response.statusCode == 200) {
        final vault = VaultModel.fromJson(
          response.data['data'] as Map<String, dynamic>,
        );

        return ApiResponse(
          success: true,
          message: response.data['message'] ?? 'Vault updated successfully',
          data: vault,
        );
      }

      return ApiResponse(
        success: false,
        message: response.data['message'] ?? 'Failed to update vault',
      );
    } on DioException catch (e) {
      return ApiResponse(
        success: false,
        message: e.response?.data['message'] ?? 'Something went wrong',
      );
    }
  }

  // DELETE VAULT
  Future<ApiResponse<void>> deleteVault(String vaultId) async {
    try {
      final response = await apiClient.delete(
        '/vault/delete/$vaultId',
        data: {"vaultId": vaultId},
      );

      if (response.statusCode == 200) {
        return ApiResponse(
          success: true,
          message: response.data['message'] ?? 'Vault deleted successfully',
        );
      }

      return ApiResponse(
        success: false,
        message: response.data['message'] ?? 'Failed to delete vault',
      );
    } on DioException catch (e) {
      return ApiResponse(
        success: false,
        message: e.response?.data['message'] ?? 'Something went wrong',
      );
    }
  }

  Future<ApiResponse<VaultModel>> unlockVault({
    required String vaultId,
    String? otp,
    bool biometricVerified = false,
    double? latitude,
    double? longitude,
  }) async {
    try {
      final data = {
        "vaultId": vaultId,
        if (otp != null) "otp": otp,
        "biometricVerified": biometricVerified,
        if (latitude != null) "latitude": latitude,
        if (longitude != null) "longitude": longitude,
      };

      final response = await apiClient.post('/vault/unlock', data: data);

      if (response.statusCode == 200) {
        final raw = response.data['data'];

        final Map<String, dynamic> vaultJson = Map<String, dynamic>.from(
          (raw is List) ? raw.first : raw,
        );

        return ApiResponse<VaultModel>(
          success: true,

          // FIX HERE
          message:
              response.data['message']?.toString() ??
              'Vault unlocked successfully',

          data: VaultModel.fromJson(vaultJson),
        );
      }

      return ApiResponse<VaultModel>(
        success: false,
        message: response.data['message']?.toString() ?? 'Unlock failed',
      );
    } catch (e) {
      return ApiResponse<VaultModel>(success: false, message: e.toString());
    }
  }
}
