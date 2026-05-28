// notification_repo.dart
import 'package:vault_guard/core/network/api_client.dart' show API;

import '../../../api_response.dart';
import 'notification_model.dart';

class NotificationRepository {
  final API apiClient;

  NotificationRepository(this.apiClient);

  Future<ApiResponse<List<NotificationModel>>> getNotifications() async {
    try {
      final response = await apiClient.get('/notifications');

      if (response.statusCode == 200 && response.data['success'] == true) {
        final List data = response.data['data'] ?? [];

        return ApiResponse<List<NotificationModel>>(
          success: true,
          message: response.data['message'] ?? "Fetched",
          data: data
              .map(
                (e) => NotificationModel.fromJson(Map<String, dynamic>.from(e)),
              )
              .toList(),
        );
      }

      return ApiResponse<List<NotificationModel>>(
        success: false,
        message: response.data['message'] ?? "Failed to fetch notifications",
        data: [],
      );
    } catch (e) {
      return ApiResponse<List<NotificationModel>>(
        success: false,
        message: e.toString(),
        data: [],
      );
    }
  }

  Future<ApiResponse<void>> markAsRead(String id) async {
    try {
      final response = await apiClient.patch('/notifications/$id/read');

      return ApiResponse<void>(
        success: response.data['success'] == true,
        message: response.data['message'] ?? "Updated",
      );
    } catch (e) {
      return ApiResponse<void>(success: false, message: e.toString());
    }
  }

  Future<ApiResponse<int>> markAllAsRead() async {
    try {
      final response = await apiClient.patch('/notifications/read-all');

      return ApiResponse<int>(
        success: response.data['success'] == true,
        message: response.data['message'] ?? "Updated",
        data: response.data['updatedCount'] ?? 0,
      );
    } catch (e) {
      return ApiResponse<int>(success: false, message: e.toString(), data: 0);
    }
  }

  Future<ApiResponse<void>> deleteNotification(String id) async {
    try {
      final response = await apiClient.delete('/notifications/$id');

      return ApiResponse<void>(
        success: response.data['success'] == true,
        message: response.data['message'] ?? "Deleted",
      );
    } catch (e) {
      return ApiResponse<void>(success: false, message: e.toString());
    }
  }
}
