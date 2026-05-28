import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../main_exports.dart';
import 'vault_model.dart';
import 'vault_repo.dart';

part 'vault_state.dart';

class VaultCubit extends Cubit<VaultState> {
  VaultCubit(this._repository) : super(const VaultInitial());

  final VaultRepository _repository;

  Future<void> getMyVaults() async {
    try {
      emit(const VaultLoading());

      final result = await _repository.getMyVaults();

      if (result.success && result.data != null) {
        emit(VaultsLoaded(result.data!));
      } else {
        emit(VaultFailure(result.message ?? 'Failed to fetch vaults'));
      }
    } catch (e) {
      emit(VaultFailure(e.toString()));
    }
  }

  Future<void> getSingleVault(String vaultId) async {
    try {
      emit(const VaultLoading());

      final result = await _repository.getSingleVault(vaultId);

      // 🔥 CASE 1: we have vault data (ALWAYS TRUE in your case)
      if (result.data != null) {
        emit(VaultLoaded(result.data!));

        // 🔥 CASE 2: vault is locked
        if (!result.success) {
          // JUST SHOW SNACKBAR + KEEP DATA
          emit(VaultFailure(result.message));
        }

        return;
      }

      // 🔥 no data at all
      emit(VaultFailure(result.message));
    } catch (e) {
      emit(VaultFailure(e.toString()));
    }
  }

  Future<void> createVault({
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
      emit(const VaultLoading());

      final result = await _repository.createVault(
        title: title,
        description: description,
        vaultType: vaultType,
        unlockMethod: unlockMethod,
        unlockDate: unlockDate,
        filePaths: filePaths,
        nomineeUserId: nomineeUserId,
        latitude: latitude,
        longitude: longitude,
        radiusInMeters: radiusInMeters,
      );

      if (result.success && result.data != null) {
        emit(VaultCreated(result.data!, result.message ?? 'Vault created'));
      } else {
        emit(VaultFailure(result.message ?? 'Failed to create vault'));
      }
    } catch (e) {
      emit(VaultFailure(e.toString()));
    }
  }

  Future<void> updateVault({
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
      emit(const VaultLoading());

      final result = await _repository.updateVault(
        vaultId: vaultId,
        title: title,
        description: description,
        vaultType: vaultType,
        unlockMethod: unlockMethod,
        unlockDate: unlockDate,
        nomineeUserId: nomineeUserId,
        latitude: latitude,
        longitude: longitude,
        radiusInMeters: radiusInMeters,
      );

      if (result.success && result.data != null) {
        emit(VaultUpdated(result.data!, result.message ?? 'Vault updated'));
      } else {
        emit(VaultFailure(result.message ?? 'Failed to update vault'));
      }
    } catch (e) {
      emit(VaultFailure(e.toString()));
    }
  }

  Future<void> deleteVault(String vaultId) async {
    try {
      emit(const VaultLoading());

      final result = await _repository.deleteVault(vaultId);

      if (result.success) {
        emit(VaultDeleted(result.message ?? 'Vault deleted'));
      } else {
        emit(VaultFailure(result.message ?? 'Failed to delete vault'));
      }
    } catch (e) {
      emit(VaultFailure(e.toString()));
    }
  }

  //   Future<void> unlockVault({
  //     required String vaultId,
  //     String? otp,
  //     bool biometricVerified = false,
  //     double? latitude,
  //     double? longitude,
  //   }) async {
  //     try {
  //       emit(const VaultLoading());

  //       final result = await _repository.unlockVault(
  //         vaultId: vaultId,
  //         otp: otp,
  //         biometricVerified: biometricVerified,
  //         latitude: latitude,
  //         longitude: longitude,
  //       );

  //       if (result.success && result.data != null) {
  //         emit(VaultUnlocked(result.data!, result.message ?? 'Vault unlocked'));
  //       } else {
  //         emit(VaultFailure(result.message ?? 'Failed to unlock vault'));
  //       }
  //     } catch (e) {
  //       emit(VaultFailure(e.toString()));
  //     }
  //   }
}
