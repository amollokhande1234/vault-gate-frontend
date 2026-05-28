import 'package:flutter_bloc/flutter_bloc.dart';

import 'vault_cubit.dart';
import 'vault_repo.dart';

class VaultUnlockCubit extends Cubit<VaultUnlockState> {
  final VaultRepository repository;

  VaultUnlockCubit(this.repository) : super(VaultUnlockInitial());

  Future<void> unlockVault({
    required String vaultId,
    String? otp,
    bool biometricVerified = false,
    double? latitude,
    double? longitude,
  }) async {
    emit(VaultUnlockLoading());

    final result = await repository.unlockVault(
      vaultId: vaultId,
      otp: otp,
      biometricVerified: biometricVerified,
      latitude: latitude,
      longitude: longitude,
    );

    if (result.success) {
      emit(VaultUnlockSuccess(vault: result.data!, message: result.message));
    } else {
      emit(
        VaultUnlockFailure(
          result.message.isNotEmpty ? result.message : "Something went wrong",
        ),
      );
    }
  }
}
