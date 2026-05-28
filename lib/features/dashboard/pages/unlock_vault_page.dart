import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:vault_guard/features/dashboard/cubit/valut_cubit/vault_unlock_cubit.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_snakbar.dart';
import '../../../core/widgets/app_text_feild.dart';
import '../cubit/valut_cubit/vault_cubit.dart';
import '../cubit/valut_cubit/vault_model.dart';

class UnlockVaultPage extends StatefulWidget {
  final String vaultId;
  final VaultModel? vault;

  const UnlockVaultPage({Key? key, required this.vaultId, this.vault})
    : super(key: key);

  @override
  State<UnlockVaultPage> createState() => _UnlockVaultPageState();
}

class _UnlockVaultPageState extends State<UnlockVaultPage> {
  late TextEditingController _otpController;
  bool _biometricVerified = false;

  @override
  void initState() {
    super.initState();
    _otpController = TextEditingController();
  }

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  Future<void> _verifyBiometric() async {
    // TODO: Implement actual biometric verification
    context.showSnackbar(
      message: 'Biometric verification would be done here',
      backgroundColor: AppColors.warning,
    );
  }

  @override
  Widget build(BuildContext context) {
    final vault = widget.vault;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        title: const Text('Unlock Vault'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (vault != null) ...[
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.border),
                ),
                child: Row(
                  children: [
                    Icon(Icons.lock, color: AppColors.danger, size: 32),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            vault.title,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Security Method: ${vault.unlockMethod?.toUpperCase() ?? "Unknown"}',
                            style: TextStyle(
                              fontSize: 13,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ],
            const Text(
              'Unlock This Vault',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Text(
              'Complete the security verification to unlock this vault',
              style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 32),
            if (vault?.unlockMethod == 'otp') ...[
              const Text(
                'Enter OTP',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              AppTextField(
                controller: _otpController,
                hintText: 'Enter 6-digit OTP',
                keyboardType: TextInputType.number,
                maxLines: 6,
                prefixIcon: const Icon(Icons.lock_outline),
              ),
              const SizedBox(height: 32),
            ] else if (vault?.unlockMethod == 'biometric') ...[
              Center(
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: Icon(
                        Icons.fingerprint,
                        size: 80,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Biometric Verification',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Place your finger on the scanner',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 32),
                    ElevatedButton(
                      onPressed: _verifyBiometric,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 12,
                        ),
                      ),
                      child: const Text('Verify Biometric'),
                    ),
                    const SizedBox(height: 16),
                    if (_biometricVerified)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.success.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.check_circle,
                              color: AppColors.success,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Verified',
                              style: TextStyle(
                                color: AppColors.success,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ] else if (vault?.unlockMethod == 'location') ...[
              Center(
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: Icon(
                        Icons.location_on,
                        size: 80,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Location-Based Unlock',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'You must be in the allowed location to unlock',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 14,
                      ),
                    ),
                    if (vault?.allowedLocation != null) ...[
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Allowed Location',
                              style: TextStyle(
                                fontSize: 12,
                                color: AppColors.textSecondary,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Latitude: ${vault!.allowedLocation!.latitude}',
                              style: const TextStyle(fontSize: 13),
                            ),
                            Text(
                              'Longitude: ${vault.allowedLocation!.longitude}',
                              style: const TextStyle(fontSize: 13),
                            ),
                            Text(
                              'Radius: ${vault.allowedLocation!.radiusInMeters}m',
                              style: const TextStyle(fontSize: 13),
                            ),
                          ],
                        ),
                      ),
                    ],
                    const SizedBox(height: 32),
                    ElevatedButton(
                      onPressed: () {
                        context.showSnackbar(
                          message: 'Location verification would be done here',
                          backgroundColor: AppColors.warning,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 12,
                        ),
                      ),
                      child: const Text('Verify Location'),
                    ),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ],
            BlocConsumer<VaultCubit, VaultState>(
              listener: (context, state) {
                if (state is VaultUnlocked) {
                  context.showSnackbar(
                    message: state.message,
                    backgroundColor: AppColors.success,
                  );
                  context.push('/vault-detail/${widget.vaultId}');
                }
                if (state is VaultFailure) {
                  context.showSnackbar(
                    message: state.error,
                    backgroundColor: AppColors.danger,
                  );
                }
              },
              builder: (context, state) {
                return AppButton(
                  title: 'Unlock Vault',
                  isLoading: state is VaultLoading,
                  onPressed: () {
                    if (vault?.unlockMethod == 'otp') {
                      if (_otpController.text.isEmpty ||
                          _otpController.text.length != 6) {
                        context.showSnackbar(
                          message: 'Please enter a valid 6-digit OTP',
                          backgroundColor: AppColors.danger,
                        );
                        return;
                      }
                      context.read<VaultUnlockCubit>().unlockVault(
                        vaultId: widget.vaultId,
                        otp: _otpController.text,
                      );
                    } else if (vault?.unlockMethod == 'biometric') {
                      if (!_biometricVerified) {
                        context.showSnackbar(
                          message: 'Please verify your biometric',
                          backgroundColor: AppColors.danger,
                        );
                        return;
                      }
                      context.read<VaultUnlockCubit>().unlockVault(
                        vaultId: widget.vaultId,
                        biometricVerified: true,
                      );
                    } else if (vault?.unlockMethod == 'location') {
                      context.read<VaultUnlockCubit>().unlockVault(
                        vaultId: widget.vaultId,
                      );
                    }
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
