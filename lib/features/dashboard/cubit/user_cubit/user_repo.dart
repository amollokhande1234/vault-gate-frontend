import '../../../../core/network/api_client.dart';
import '../../../auth/cubit/login_response_model.dart';

class UserRepository {
  final API apiClient;

  UserRepository({required this.apiClient});

  Future<List<UserModel>> getAllUsers() async {
    try {
      final response = await apiClient.get('/users/all');

      final List data = response.data['data'];

      return (response.data['data'] as List)
          .map((e) => UserModel.fromJson(e))
          .toList();
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<UserModel> getUserById(String userId) async {
    final response = await apiClient.get('/users/$userId');

    return UserModel.fromJson(response.data['data']);
  }
}
