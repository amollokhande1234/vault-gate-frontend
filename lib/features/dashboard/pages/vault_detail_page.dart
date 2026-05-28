// import 'dart:ui';
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

// import '../../../core/constants/app_colors.dart';
// import '../../../core/widgets/app_snakbar.dart';
// import '../../../main_exports.dart';
// import '../cubit/valut_cubit/vault_cubit.dart';
// import '../cubit/valut_cubit/vault_model.dart';

// class VaultDetailPage extends StatefulWidget {
//   final String vaultId;

//   const VaultDetailPage({super.key, required this.vaultId});

//   @override
//   State<VaultDetailPage> createState() => _VaultDetailPageState();
// }

// class _VaultDetailPageState extends State<VaultDetailPage> {
//   bool _isVerified = false;
//   @override
//   void initState() {
//     super.initState();
//     context.read<VaultCubit>().getSingleVault(widget.vaultId);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         title: const Text("Vault"),
//         foregroundColor: AppColors.textPrimary,
//       ),

//       body: BlocConsumer<VaultCubit, VaultState>(
//         listener: (context, state) {
//           if (state is VaultFailure) {
//             context.showSnackbar(
//               message: state.error,
//               backgroundColor: AppColors.danger,
//             );
//           }

//           if (state is VaultUnlocked) {
//             WidgetsBinding.instance.addPostFrameCallback((_) {
//               if (context.mounted) {
//                 context.push('/home');
//               }
//             });
//           }
//         },

//         builder: (context, state) {
//           if (state is VaultLoading) {
//             return const Center(child: CircularProgressIndicator());
//           }

//           if (state is! VaultLoaded) {
//             return const SizedBox();
//           }

//           final vault = state.vault;

//           return CustomScrollView(
//             physics: const BouncingScrollPhysics(),
//             slivers: [
//               SliverToBoxAdapter(child: _headerCard(vault)),

//               SliverToBoxAdapter(child: const SizedBox(height: 12)),

//               SliverToBoxAdapter(child: _infoCard(vault)),

//               SliverToBoxAdapter(child: const SizedBox(height: 12)),

//               SliverToBoxAdapter(child: _statusBanner(vault)),

//               SliverToBoxAdapter(child: const SizedBox(height: 16)),

//               _filesGrid(vault),
//             ],
//           );
//         },
//       ),
//     );
//   }

//   // ---------------- HEADER ----------------
//   Widget _headerCard(VaultModel vault) {
//     return Padding(
//       padding: const EdgeInsets.all(16),
//       child: Container(
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(18),
//         ),
//         child: Row(
//           children: [
//             Container(
//               padding: const EdgeInsets.all(10),
//               decoration: BoxDecoration(
//                 color: vault.isLocked
//                     ? AppColors.danger.withOpacity(0.1)
//                     : AppColors.success.withOpacity(0.1),
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: Icon(
//                 vault.isLocked ? Icons.lock : Icons.lock_open,
//                 color: vault.isLocked ? AppColors.danger : AppColors.success,
//               ),
//             ),

//             const SizedBox(width: 12),

//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     vault.title,
//                     style: const TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.w700,
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     vault.description ?? "No description",
//                     style: const TextStyle(color: AppColors.textSecondary),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // ---------------- INFO ----------------
//   Widget _infoCard(VaultModel vault) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       child: Container(
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(18),
//         ),
//         child: Column(
//           children: [
//             _row("Status", vault.isLocked ? "Locked" : "Unlocked"),
//             _row("Type", vault.isPublic ? "Public" : "Private"),
//             _row("Files", "${vault.files.length}"),
//             _row(
//               "Unlock Date",
//               "${vault.unlockDate.day}/${vault.unlockDate.month}/${vault.unlockDate.year}",
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _row(String title, String value) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 6),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(title, style: const TextStyle(color: Colors.grey)),
//           Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
//         ],
//       ),
//     );
//   }

//   // ---------------- STATUS ----------------
//   Widget _statusBanner(VaultModel vault) {
//     if (!vault.isLocked) return const SizedBox();

//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       child: Container(
//         padding: const EdgeInsets.all(14),
//         decoration: BoxDecoration(
//           color: AppColors.warning.withOpacity(0.1),
//           borderRadius: BorderRadius.circular(14),
//         ),
//         child: const Row(
//           children: [
//             Icon(Icons.info_outline),
//             SizedBox(width: 10),
//             Expanded(
//               child: Text(
//                 "This vault is locked. Files will be visible after unlocking.",
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // ---------------- FILE GRID ----------------
//   Widget _filesGrid(VaultModel vault) {
//     return SliverPadding(
//       padding: const EdgeInsets.all(16),
//       sliver: SliverGrid(
//         delegate: SliverChildBuilderDelegate((context, index) {
//           final file = vault.files[index];

//           return _fileTile(file.fileUrl, vault.isLocked);
//         }, childCount: vault.files.length),
//         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: 2,
//           crossAxisSpacing: 12,
//           mainAxisSpacing: 12,
//         ),
//       ),
//     );
//   }

//   Widget _fileTile(String url, bool isLocked) {
//     return ClipRRect(
//       borderRadius: BorderRadius.circular(14),
//       child: Stack(
//         fit: StackFit.expand,
//         children: [
//           CachedNetworkImage(imageUrl: url, fit: BoxFit.cover),

//           if (isLocked)
//             BackdropFilter(
//               filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
//               child: Container(color: Colors.black.withOpacity(0.3)),
//             ),

//           if (isLocked)
//             const Center(
//               child: Icon(Icons.lock, color: Colors.white, size: 40),
//             ),
//         ],
//       ),
//     );
//   }
// }

import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';
import 'package:vault_guard/core/secure_storage.dart/biometric_service.dart';
import 'package:vault_guard/core/widgets/show_image_preview.dart';
import 'package:vault_guard/main_exports.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/utils/getLocationformLatLong.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_snakbar.dart';
import '../../../core/widgets/app_text_feild.dart';
import '../cubit/otp_cubit.dart/otp_cubit.dart';
import '../cubit/otp_cubit.dart/otp_state.dart';
import '../cubit/user_cubit/user_cubit.dart';
import '../cubit/user_cubit/user_state.dart';
import '../cubit/valut_cubit/vault_cubit.dart';
import '../cubit/valut_cubit/vault_model.dart';
import '../cubit/valut_cubit/vault_unlock_cubit.dart';
import 'create_vault_page.dart';

class VaultDetailPage extends StatefulWidget {
  final String vaultId;

  const VaultDetailPage({super.key, required this.vaultId});

  @override
  State<VaultDetailPage> createState() => _VaultDetailPageState();
}

class _VaultDetailPageState extends State<VaultDetailPage> {
  final TextEditingController otpController = TextEditingController();

  bool otpSent = false;
  bool isSendingOtp = false;
  bool isVerified = false;

  bool biometricVerified = false;
  bool locationVerified = false;

  String nomineeEmail = "";
  String nomineeName = "";

  VaultModel? cachedVault;

  @override
  void initState() {
    super.initState();
    context.read<VaultCubit>().getSingleVault(widget.vaultId);
  }

  @override
  void dispose() {
    otpController.dispose();
    super.dispose();
  }

  Future<void> _sendOtp(String email) async {
    try {
      setState(() {
        isSendingOtp = true;
      });

      await context.read<OtpCubit>().sendOtp(email);

      setState(() {
        otpSent = true;
      });

      if (mounted) {
        context.showSnackbar(
          message: "OTP sent successfully",
          backgroundColor: AppColors.success,
        );
      }
    } catch (e) {
      print('OTP Exe' + e.toString());
      context.showSnackbar(
        message: e.toString(),
        backgroundColor: AppColors.danger,
      );
    } finally {
      setState(() {
        isSendingOtp = false;
      });
    }
  }

  bool canViewFiles(VaultModel vault) {
    if (vault.isPublic) {
      return true;
    }

    return isVerified;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      // appBar: AppBar(
      //   title: const Text("Vault Details"),

      //   color: const Color(0xFFF5F6FA),
      //   foregroundColor: AppColors.textPrimary,
      //   elevation: 0,
      // ),

      /*
      body: BlocConsumer<VaultCubit, VaultState>(
        listener: (context, state) {
          if (state is VaultFailure) {
            context.showSnackbar(
              message: state.error,
              backgroundColor: AppColors.danger,
            );
          }

          if (state is VaultLoaded) {
            if (state.vault.nominee != null) {
              context.read<UserCubit>().getUserById(
                state.vault.nominee!.nomineeUserId,
              );
            }
          }

          if (state is VaultUnlocked) {
            setState(() {
              isVerified = true;
            });

            context.showSnackbar(
              message: "Vault unlocked successfully",
              backgroundColor: AppColors.success,
            );
          }
        },

        builder: (context, state) {
          if (state is VaultLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is! VaultLoaded) {
            return const SizedBox();
          }

          final vault = state.vault;

          return BlocListener<UserCubit, UserState>(
            listener: (context, state) {
              if (state is UserFetch) {
                setState(() {
                  nomineeEmail = state.user.email;
                  nomineeName = state.user.username;
                });
              }
            },
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  /// HEADER
                  _headerCard(vault),

                  const SizedBox(height: 16),

                  /// INFO
                  _infoCard(vault),

                  const SizedBox(height: 16),

                  /// SECURITY
                  if (!vault.isPublic && !isVerified) _unlockSection(vault),

                  const SizedBox(height: 20),

                  /// FILES TITLE
                  Row(
                    children: [
                      const Icon(Icons.folder),
                      const SizedBox(width: 8),
                      Text(
                        "Vault Files (${vault.files.length})",
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: vault.files.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                        ),
                    itemBuilder: (_, index) {
                      return _fileTile(
                        vault.files[index].fileUrl,
                        !canViewFiles(vault),
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
      */
      body: BlocConsumer<VaultCubit, VaultState>(
        listener: (context, state) {
          if (state is VaultFailure) {
            final vault = cachedVault;

            if (vault != null) {
              // 🔥 DO NOT JUST SHOW SNACKBAR — KEEP UI ALIVE

              context.showSnackbar(
                message: state.error,
                backgroundColor: AppColors.danger,
              );

              return;
            }

            context.showSnackbar(
              message: state.error,
              backgroundColor: AppColors.danger,
            );
          }

          if (state is VaultLoaded) {
            cachedVault = state.vault; // 🔥 SAVE IT

            if (state.vault.nominee != null) {
              context.read<UserCubit>().getUserById(
                state.vault.nominee!.nomineeUserId,
              );
            }
          }

          if (state is VaultUnlocked) {
            setState(() {
              isVerified = true;
            });

            context.showSnackbar(
              message: "Vault unlocked successfully",
              backgroundColor: AppColors.success,
            );
          }
        },

        builder: (context, state) {
          if (state is VaultLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          final vault = cachedVault;

          if (state is VaultLoading && cachedVault == null) {
            return const Center(child: CircularProgressIndicator());
          }

          if (vault == null) {
            return const SizedBox(); // or empty screen
          }

          // final vault = (state is VaultLoaded) ? state.vault : null;

          return BlocListener<UserCubit, UserState>(
            listener: (context, state) {
              if (state is UserFetch) {
                setState(() {
                  nomineeEmail = state.user.email;
                  nomineeName = state.user.username;
                });
              }
            },

            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 30),

              child: SafeArea(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// ================= HEADER =================
                    Container(
                      padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),

                      decoration: const BoxDecoration(
                        color: Colors.white,

                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(32),
                          bottomRight: Radius.circular(32),
                        ),
                      ),

                      child: Column(
                        children: [
                          Row(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  context.pop();
                                },

                                child: Container(
                                  width: 48,
                                  height: 48,

                                  decoration: BoxDecoration(
                                    color: AppColors.white,
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(color: AppColors.border),
                                  ),

                                  child: const Icon(
                                    Icons.arrow_back_ios_new_rounded,
                                    size: 18,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                              ),

                              const SizedBox(width: 14),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,

                                  children: [
                                    Text(
                                      vault.title,
                                      style: const TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.w800,
                                        color: AppColors.textPrimary,
                                      ),
                                    ),

                                    const SizedBox(height: 4),

                                    Text(
                                      vault.description?.isEmpty ?? true
                                          ? "Secure vault details"
                                          : vault.description!,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        color: AppColors.textSecondary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              Container(
                                padding: const EdgeInsets.all(12),

                                decoration: BoxDecoration(
                                  color: vault.isLocked
                                      ? Colors.red.withOpacity(.1)
                                      : Colors.green.withOpacity(.1),

                                  borderRadius: BorderRadius.circular(16),
                                ),

                                child: Icon(
                                  vault.isLocked
                                      ? Icons.lock_rounded
                                      : Icons.lock_open_rounded,

                                  color: vault.isLocked
                                      ? Colors.red
                                      : Colors.green,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 24),

                          /// STATUS CARDS
                          Row(
                            children: [
                              Expanded(
                                child: _topStatCard(
                                  "Status",
                                  vault.status,
                                  vault.isLocked
                                      ? Icons.lock_outline_rounded
                                      : Icons.lock_open_rounded,
                                ),
                              ),

                              const SizedBox(width: 12),

                              Expanded(
                                child: _topStatCard(
                                  "Files",
                                  vault.files.length.toString(),
                                  Icons.folder_outlined,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    /// ================= INFO =================
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),

                      child: Container(
                        padding: const EdgeInsets.all(18),

                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24),
                        ),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            const Text(
                              "Vault Information",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),

                            const SizedBox(height: 18),

                            _modernInfoRow(
                              Icons.shield_outlined,
                              "Vault Type",
                              vault.vaultType,
                            ),

                            _modernInfoRow(
                              Icons.security_outlined,
                              "Unlock Method",
                              vault.unlockMethod ?? "-",
                            ),

                            _modernInfoRow(
                              Icons.calendar_month_outlined,
                              "Unlock Date",
                              DateFormat(
                                'dd MMM yyyy • hh:mm a',
                              ).format(vault.unlockDate.toLocal()),
                            ),

                            _modernInfoRow(
                              Icons.person_outline_rounded,
                              "Nominee",
                              nomineeName.isEmpty ? "-" : nomineeName,
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    /// ================= SECURITY =================
                    Column(
                      children: [
                        if (vault.isLocked)
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: _lockedPreviewSection(vault),
                          )
                        else if (!vault.isPublic && !isVerified)
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: _unlockSection(vault),
                          ),
                      ],
                    ),
                    const SizedBox(height: 22),

                    /// ================= FILES =================
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),

                      child: Row(
                        children: [
                          const Icon(Icons.folder_copy_outlined),

                          const SizedBox(width: 10),

                          Text(
                            "Vault Files (${vault.files.length})",
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),

                      child: GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),

                        itemCount: vault.files.length,

                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: 14,
                              crossAxisSpacing: 14,
                              childAspectRatio: .95,
                            ),

                        itemBuilder: (_, index) {
                          return GestureDetector(
                            onTap: () {
                              if (canViewFiles(vault))
                                showImagePreview(
                                  vault.files[index].fileUrl,
                                  context,
                                );
                            },
                            child: _modernFileTile(
                              vault.files[index].fileUrl,
                              !canViewFiles(vault),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  /// ================= MODERN INFO ROW =================

  Widget _modernInfoRow(IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),

      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),

            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(.08),
              borderRadius: BorderRadius.circular(14),
            ),

            child: Icon(icon, size: 20, color: AppColors.primary),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// ================= TOP STATUS CARD =================

  Widget _topStatCard(String title, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: const Color(0xFFF5F6FA),
        borderRadius: BorderRadius.circular(20),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Icon(icon, color: AppColors.primary),

          const SizedBox(height: 14),

          Text(
            value,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),

          const SizedBox(height: 4),

          Text(
            title,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  /// ================= MODERN FILE TILE =================

  Widget _modernFileTile(String imageUrl, bool blur) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),

      child: Stack(
        fit: StackFit.expand,

        children: [
          CachedNetworkImage(imageUrl: imageUrl, fit: BoxFit.cover),

          if (blur)
            BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),

              child: Container(color: Colors.black.withOpacity(.25)),
            ),

          if (blur)
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withOpacity(.15),
                    Colors.black.withOpacity(.45),
                  ],

                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),

          if (blur)
            const Center(
              child: Icon(Icons.lock_rounded, size: 42, color: Colors.white),
            ),
        ],
      ),
    );
  }

  Widget _headerCard(VaultModel vault) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: vault.isLocked
                ? Colors.red.shade100
                : Colors.green.shade100,
            child: Icon(
              vault.isLocked ? Icons.lock : Icons.lock_open,
              color: vault.isLocked ? Colors.red : Colors.green,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  vault.title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  vault.description ?? "",
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoCard(VaultModel vault) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          _row("Status", vault.status),
          _row("Type", vault.vaultType),
          _row("Files", vault.files.length.toString()),
          _row("Unlock Method", vault.unlockMethod ?? "-"),
          _row("Unlock Date", vault.unlockDate.toString()),
        ],
      ),
    );
  }

  Widget _row(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _unlockSection(VaultModel vault) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(.1),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.security, size: 42, color: AppColors.primary),
          ),

          const SizedBox(height: 16),

          Text(
            "Vault Verification",
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),

          const SizedBox(height: 6),

          Text(
            "Complete the verification process to access vault files.",
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
          ),

          const SizedBox(height: 24),

          /// ================= OTP =================
          if (vault.unlockMethod == "otp")
            BlocConsumer<OtpCubit, OtpState>(
              listener: (context, state) {
                if (state is OtpSent) {
                  setState(() {
                    otpSent = true;
                  });

                  context.showSnackbar(
                    message: state.message,
                    backgroundColor: AppColors.success,
                  );
                }

                if (state is OtpFailure) {
                  context.showSnackbar(
                    message: state.error,
                    backgroundColor: AppColors.danger,
                  );
                }
              },
              builder: (context, otpState) {
                return Column(
                  children: [
                    if (!otpSent)
                      AppButton(
                        title: "Send OTP",
                        isLoading: otpState is OtpLoading,
                        onPressed: () {
                          final email = nomineeEmail ?? ""; // nominee email

                          if (email.isEmpty) {
                            context.showSnackbar(
                              message: "Nominee email not found",
                              backgroundColor: AppColors.danger,
                            );
                            return;
                          }

                          // context.read<OtpCubit>().sendOtp(email);
                          _sendOtp(email);
                        },
                      ),

                    if (otpSent) ...[
                      AppTextField(
                        controller: otpController,
                        hintText: "Enter 6 Digit OTP",
                        keyboardType: TextInputType.number,
                        prefixIcon: const Icon(Icons.password),
                      ),

                      const SizedBox(height: 16),

                      AppButton(
                        title: "Verify OTP & Unlock Vault",
                        isLoading: otpState is OtpLoading,
                        onPressed: () {
                          if (otpController.text.trim().length != 6) {
                            context.showSnackbar(
                              message: "Enter valid OTP",
                              backgroundColor: AppColors.danger,
                            );
                            return;
                          }

                          context.read<VaultUnlockCubit>().unlockVault(
                            vaultId: vault.id,
                            otp: otpController.text.trim(),
                          );
                        },
                      ),

                      const SizedBox(height: 12),

                      TextButton(
                        onPressed: () {
                          final email = nomineeEmail ?? "";

                          context.read<OtpCubit>().sendOtp(email);
                        },
                        child: const Text("Resend OTP"),
                      ),
                    ],
                  ],
                );
              },
            ),

          /// ================= BIOMETRIC =================
          if (vault.unlockMethod == "biometric")
            Column(
              children: [
                Icon(Icons.fingerprint, size: 90, color: AppColors.primary),

                const SizedBox(height: 12),

                const Text(
                  "Use your fingerprint or Face ID",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),

                const SizedBox(height: 20),

                AppButton(
                  title: "Verify Biometric",
                  onPressed: () async {
                    if (await BiometricHelper.authenticate()) {
                      setState(() {
                        isVerified = true;
                      });
                    }

                    /// Call Local Authentication Here

                    // context.read<VaultCubit>().unlockVault(
                    //   vaultId: vault.id,
                    //   biometricVerified: true,
                    // );
                  },
                ),
              ],
            ),

          /// ================= LOCATION =================
          if (vault.unlockMethod == "location")
            Column(
              children: [
                Icon(Icons.location_on, size: 90, color: AppColors.primary),

                const SizedBox(height: 12),

                const Text(
                  "Location verification required",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),

                const SizedBox(height: 12),

                if (vault.allowedLocation != null)
                  //
                  FutureBuilder<String>(
                    future: getReadableAddress(
                      vault.allowedLocation!.latitude,
                      vault.allowedLocation!.longitude,
                    ),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          child: const Text("Loading location..."),
                        );
                      }

                      if (snapshot.hasError) {
                        return Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          child: const Text("Failed to load location"),
                        );
                      }

                      final address = snapshot.data ?? "Unknown location";

                      return Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Location: $address"),
                            const SizedBox(height: 6),
                            Text(
                              "Radius: ${vault.allowedLocation!.radiusInMeters} m",
                            ),
                          ],
                        ),
                      );
                    },
                  ),

                const SizedBox(height: 20),

                BlocConsumer<VaultUnlockCubit, VaultUnlockState>(
                  listener: (context, state) {
                    if (state is VaultUnlockSuccess) {
                      setState(() {
                        isVerified = true;
                      });

                      context.showSnackbar(
                        message: state.message,
                        backgroundColor: AppColors.success,
                      );
                    }

                    if (state is VaultUnlockFailure) {
                      debugPrint("Error. hjadhafh" + state.error.toString());
                      context.showSnackbar(
                        message: state.error,
                        backgroundColor: AppColors.danger,
                      );
                    }
                  },
                  builder: (context, state) {
                    final isLoading = state is VaultUnlockLoading;

                    return AppButton(
                      title: "Verify Current Location",
                      isLoading: isLoading,
                      onPressed: () async {
                        Position position = await Geolocator.getCurrentPosition(
                          desiredAccuracy: LocationAccuracy.high,
                        );

                        context.read<VaultUnlockCubit>().unlockVault(
                          vaultId: vault.id,
                          latitude: position.latitude,
                          longitude: position.longitude,
                        );
                      },
                    );
                  },
                ),
              ],
            ),
        ],
      ),
    );
  }

  String _remaining(DateTime unlockDate) {
    final diff = unlockDate.difference(DateTime.now());

    if (diff.isNegative) {
      return "Ready";
    }

    if (diff.inDays > 0) {
      return "${diff.inDays}d left";
    }

    if (diff.inHours > 0) {
      return "${diff.inHours}h left";
    }

    if (diff.inMinutes > 0) {
      return "${diff.inMinutes}m left";
    }

    return "Soon";
  }

  Widget _lockedPreviewSection(VaultModel vault) {
    final remaining = _remaining(vault.unlockDate);

    return Container(
      height: 260,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        image: vault.files.isNotEmpty
            ? DecorationImage(
                image: NetworkImage(vault.files.first.fileUrl),
                fit: BoxFit.cover,
              )
            : null,
        color: Colors.grey.shade300,
      ),
      child: Stack(
        children: [
          /// blur overlay
          ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
              child: Container(color: Colors.black.withOpacity(0.35)),
            ),
          ),

          /// lock icon
          const Center(
            child: Icon(Icons.lock_rounded, size: 60, color: Colors.white),
          ),

          /// remaining time TOP badge
          Positioned(
            top: 16,
            right: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.5),
                borderRadius: BorderRadius.circular(100),
              ),
              child: Text(
                remaining,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 12,
                ),
              ),
            ),
          ),

          /// bottom text
          Positioned(
            bottom: 16,
            left: 16,
            right: 16,
            child: Text(
              "Vault is locked. You can’t access content yet.",
              style: TextStyle(
                color: Colors.white.withOpacity(0.9),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _fileTile(String imageUrl, bool blur) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: Stack(
        fit: StackFit.expand,
        children: [
          CachedNetworkImage(imageUrl: imageUrl, fit: BoxFit.cover),

          if (blur)
            BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
              child: Container(color: Colors.black.withOpacity(0.3)),
            ),

          if (blur)
            const Center(
              child: Icon(Icons.lock, size: 42, color: Colors.white),
            ),
        ],
      ),
    );
  }
}
