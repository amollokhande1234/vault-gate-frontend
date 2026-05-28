// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:go_router/go_router.dart';
// import 'package:vault_guard/features/dashboard/cubit/profile_cubit.dart/profile_cubit.dart';
// import 'package:vault_guard/features/dashboard/cubit/profile_cubit.dart/profile_state.dart';

// import '../../../core/constants/app_colors.dart';
// import '../../../core/widgets/app_snakbar.dart';
// import '../../dashboard/bottom_nav_bar.dart';

// class ProfilePage extends StatefulWidget {
//   const ProfilePage({super.key});

//   @override
//   State<ProfilePage> createState() => _ProfilePageState();
// }

// class _ProfilePageState extends State<ProfilePage> {
//   @override
//   void initState() {
//     super.initState();

//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       context.read<ProfileCubit>().getProfile();
//     });
//   }

//   Widget tile({
//     required IconData icon,
//     required String title,
//     VoidCallback? onTap,
//   }) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 12),
//       decoration: BoxDecoration(
//         color: AppColors.white,
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(color: AppColors.border),
//       ),
//       child: Material(
//         color: Colors.transparent,
//         child: ListTile(
//           onTap: onTap,
//           leading: Icon(icon),
//           title: Text(title),
//           trailing: const Icon(Icons.arrow_forward_ios, size: 16),
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       // bottomNavigationBar: const AppBottomNavBar(currentIndex: 3),
//       body: SafeArea(
//         child: BlocConsumer<ProfileCubit, ProfileState>(
//           listener: (context, state) {
//             if (state is ProfileFailure) {
//               context.showSnackbar(
//                 message: state.error,
//                 backgroundColor: AppColors.danger,
//               );
//             }

//             if (state is ProfileUpdated) {
//               context.showSnackbar(
//                 message: state.message,
//                 backgroundColor: AppColors.success,
//               );

//               context.read<ProfileCubit>().getProfile();
//             }

//             if (state is ProfileDeleted) {
//               context.showSnackbar(
//                 message: state.message,
//                 backgroundColor: AppColors.success,
//               );

//               context.go('/login');
//             }
//           },
//           builder: (context, state) {
//             if (state is ProfileLoading) {
//               return const Center(child: CircularProgressIndicator());
//             }

//             if (state is ProfileLoaded) {
//               final user = state.profile;

//               return Padding(
//                 padding: const EdgeInsets.all(20),
//                 child: Column(
//                   children: [
//                     const SizedBox(height: 20),

//                     CircleAvatar(
//                       radius: 50,
//                       backgroundColor: AppColors.primary,
//                       child: Text(
//                         user.username.substring(0, 1).toUpperCase(),
//                         style: const TextStyle(
//                           color: Colors.white,
//                           fontSize: 32,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),

//                     const SizedBox(height: 16),

//                     Text(
//                       user.username,
//                       style: const TextStyle(
//                         fontSize: 22,
//                         fontWeight: FontWeight.w700,
//                       ),
//                     ),

//                     const SizedBox(height: 6),

//                     Text(
//                       user.email,
//                       style: TextStyle(color: AppColors.textSecondary),
//                     ),

//                     const SizedBox(height: 32),
//                     tile(
//                       icon: Icons.edit,
//                       title: "Edit Profile",
//                       onTap: () =>
//                           _showEditProfileSheet(user.username, user.email),
//                     ),

//                     tile(
//                       icon: Icons.security,
//                       title: "Security Settings",
//                       onTap: () {
//                         context.push('/security-settings');
//                       },
//                     ),

//                     tile(icon: Icons.info_outline, title: "About App"),

//                     const Spacer(),

//                     SizedBox(
//                       width: double.infinity,
//                       child: ElevatedButton(
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: AppColors.danger,
//                           foregroundColor: Colors.white,
//                         ),
//                         onPressed: _showDeleteDialog,
//                         child: const Text("Delete Account"),
//                       ),
//                     ),
//                   ],
//                 ),
//               );
//             }

//             return const SizedBox();
//           },
//         ),
//       ),
//     );
//   }

//   void _showDeleteDialog() {
//     showDialog(
//       context: context,
//       builder: (_) => AlertDialog(
//         title: const Text("Delete Account"),
//         content: const Text(
//           "Are you sure you want to delete your account permanently?",
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text("Cancel"),
//           ),
//           TextButton(
//             onPressed: () {
//           context.pop();

//               context.read<ProfileCubit>().deleteAccount();
//             },
//             child: const Text("Delete", style: TextStyle(color: Colors.red)),
//           ),
//         ],
//       ),
//     );
//   }

//   void _showEditProfileSheet(String currentUsername, String currentEmail) {
//     final usernameController = TextEditingController(text: currentUsername);

//     final emailController = TextEditingController(text: currentEmail);

//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: Colors.white,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
//       ),
//       builder: (context) {
//         return Padding(
//           padding: EdgeInsets.only(
//             left: 20,
//             right: 20,
//             top: 24,
//             bottom: MediaQuery.of(context).viewInsets.bottom + 20,
//           ),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Container(
//                 width: 50,
//                 height: 5,
//                 decoration: BoxDecoration(
//                   color: Colors.grey.shade300,
//                   borderRadius: BorderRadius.circular(100),
//                 ),
//               ),

//               const SizedBox(height: 24),

//               const Text(
//                 "Update Profile",
//                 style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
//               ),

//               const SizedBox(height: 24),

//               TextField(
//                 controller: usernameController,
//                 decoration: InputDecoration(
//                   labelText: "Username",
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 16),

//               TextField(
//                 controller: emailController,
//                 keyboardType: TextInputType.emailAddress,
//                 decoration: InputDecoration(
//                   labelText: "Email",
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 24),

//               SizedBox(
//                 width: double.infinity,
//                 height: 50,
//                 child: ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: AppColors.primary,
//                     foregroundColor: Colors.white,
//                   ),
//                   onPressed: () {
//                     final username = usernameController.text.trim();

//                     final email = emailController.text.trim();

//                     if (username.isEmpty || email.isEmpty) {
//                       context.showSnackbar(
//                         message: "All fields are required",
//                         backgroundColor: AppColors.danger,
//                       );
//                       return;
//                     }

//                 context.pop();

//                     context.read<ProfileCubit>().updateProfile(
//                       username: username,
//                       email: email,
//                     );
//                   },
//                   child: const Text("Save Changes"),
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shimmer/shimmer.dart';
import 'package:vault_guard/core/secure_storage.dart/local_storage.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/app_snakbar.dart';

import '../../dashboard/cubit/notication/profile_cubit.dart/profile_cubit.dart';
import '../../dashboard/cubit/notication/profile_cubit.dart/profile_state.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProfileCubit>().getProfile();
    });
  }

  File? selectedImage;

  final picker = ImagePicker();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8F3),

      body: SafeArea(
        child: BlocConsumer<ProfileCubit, ProfileState>(
          listener: (context, state) {
            if (state is ProfileFailure) {
              context.showSnackbar(
                message: state.error,
                backgroundColor: AppColors.danger,
              );
            }

            if (state is ProfileUpdated) {
              context.showSnackbar(
                message: state.message,
                backgroundColor: AppColors.success,
              );

              context.read<ProfileCubit>().getProfile();
            }

            if (state is ProfileDeleted) {
              context.showSnackbar(
                message: state.message,
                backgroundColor: AppColors.success,
              );

              context.go('/login');
            }
          },

          builder: (context, state) {
            if (state is ProfileLoading) {
              return _profileShimmer();
            }

            if (state is ProfileLoaded) {
              final user = state.profile;

              return RefreshIndicator(
                color: AppColors.primary,
                backgroundColor: Colors.white,

                onRefresh: () async {
                  context.read<ProfileCubit>().getProfile();
                },

                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),

                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 120),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      /// ================= HEADER =================
                      const Text(
                        "Profile",
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w800,
                          color: AppColors.textPrimary,
                          letterSpacing: -.5,
                        ),
                      ),

                      const SizedBox(height: 6),

                      const Text(
                        "Manage your account & security",
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.textSecondary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      const SizedBox(height: 28),

                      /// ================= PROFILE CARD =================
                      Container(
                        width: double.infinity,

                        padding: const EdgeInsets.all(24),

                        decoration: BoxDecoration(
                          color: AppColors.white,

                          borderRadius: BorderRadius.circular(30),

                          border: Border.all(color: AppColors.border),

                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(.03),
                              blurRadius: 24,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),

                        child: Column(
                          children: [
                            /// AVATAR
                            StatefulBuilder(
                              builder: (context, setSheetState) {
                                return GestureDetector(
                                  onTap: () async {
                                    final picked = await picker.pickImage(
                                      source: ImageSource.gallery,
                                      imageQuality: 70,
                                    );

                                    if (picked != null) {
                                      setSheetState(() {
                                        selectedImage = File(picked.path);
                                      });
                                    }
                                  },
                                  child: Stack(
                                    children: [
                                      Container(
                                        width: 100,
                                        height: 100,

                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,

                                          gradient:
                                              user.profileImage == null ||
                                                  user.profileImage!.isEmpty
                                              ? const LinearGradient(
                                                  colors: [
                                                    AppColors.primary,
                                                    Color(0xFF94B97B),
                                                  ],
                                                )
                                              : null,

                                          image:
                                              user.profileImage != null &&
                                                  user.profileImage!.isNotEmpty
                                              ? DecorationImage(
                                                  image: NetworkImage(
                                                    user.profileImage!,
                                                  ),
                                                  fit: BoxFit.cover,
                                                )
                                              : null,
                                        ),

                                        alignment: Alignment.center,

                                        child:
                                            user.profileImage == null ||
                                                user.profileImage!.isEmpty
                                            ? Text(
                                                user.username[0].toUpperCase(),
                                                style: const TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 34,
                                                  fontWeight: FontWeight.w800,
                                                ),
                                              )
                                            : null,
                                      ),

                                      Positioned(
                                        bottom: 0,
                                        right: 0,

                                        child: Container(
                                          width: 34,
                                          height: 34,

                                          decoration: BoxDecoration(
                                            color: AppColors.primary,
                                            shape: BoxShape.circle,
                                            border: Border.all(
                                              color: Colors.white,
                                              width: 3,
                                            ),
                                          ),

                                          child: const Icon(
                                            Icons.camera_alt_rounded,
                                            size: 16,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),

                            const SizedBox(height: 18),

                            Text(
                              user.username,

                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                                color: AppColors.textPrimary,
                              ),
                            ),

                            const SizedBox(height: 8),

                            Text(
                              user.email,

                              style: const TextStyle(
                                fontSize: 14,
                                color: AppColors.textSecondary,
                                fontWeight: FontWeight.w500,
                              ),
                            ),

                            const SizedBox(height: 24),

                            /// QUICK INFO
                            Row(
                              children: [
                                Expanded(
                                  child: _miniInfoCard(
                                    icon: Icons.security_rounded,
                                    title: "Protected",
                                    value: "Secure",
                                  ),
                                ),

                                const SizedBox(width: 12),

                                Expanded(
                                  child: _miniInfoCard(
                                    icon: Icons.lock_outline_rounded,
                                    title: "Vaults",
                                    value: "Active",
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 30),

                      /// ================= SETTINGS =================
                      const Text(
                        "Settings",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),

                      const SizedBox(height: 18),

                      _modernTile(
                        icon: Icons.edit_outlined,
                        title: "Edit Profile",
                        subtitle: "Update username & email",

                        onTap: () {
                          // _showEditProfileSheet(user.username);

                          context.push(
                            '/edit-profile',
                            extra: {
                              "username": user.username,
                              "email": user.email,
                              "profileImage": user.profileImage,
                            },
                          );
                        },
                      ),

                      _modernTile(
                        icon: Icons.security_outlined,
                        title: "Security Settings",
                        subtitle: "Manage account protection",

                        onTap: () {
                          context.push('/security-settings');
                        },
                      ),

                      // _modernTile(
                      //   icon: Icons.info_outline_rounded,
                      //   title: "About App",
                      //   subtitle: "Version & information",
                      // ),

                      // _modernTile(
                      //   icon: Icons.password_outlined,
                      //   title: "Change Password",
                      //   subtitle: "update password",
                      // ),
                      const SizedBox(height: 28),

                      /// ================= DANGER ZONE =================
                      const Text(
                        "Danger Zone",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Colors.red,
                        ),
                      ),

                      const SizedBox(height: 18),

                      GestureDetector(
                        onTap: _showDeleteDialog,

                        child: Container(
                          width: double.infinity,

                          padding: const EdgeInsets.all(18),

                          decoration: BoxDecoration(
                            color: Colors.red.withOpacity(.06),

                            borderRadius: BorderRadius.circular(22),

                            border: Border.all(
                              color: Colors.red.withOpacity(.12),
                            ),
                          ),

                          child: Row(
                            children: [
                              Container(
                                width: 52,
                                height: 52,

                                decoration: BoxDecoration(
                                  color: Colors.red.withOpacity(.10),

                                  borderRadius: BorderRadius.circular(16),
                                ),

                                child: const Icon(
                                  Icons.delete_outline_rounded,
                                  color: Colors.red,
                                ),
                              ),

                              const SizedBox(width: 16),

                              const Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,

                                  children: [
                                    Text(
                                      "Delete Account",
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.textPrimary,
                                      ),
                                    ),

                                    SizedBox(height: 4),

                                    Text(
                                      "Permanently remove your account",
                                      style: TextStyle(
                                        fontSize: 13,
                                        color: AppColors.textSecondary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const Icon(
                                Icons.arrow_forward_ios_rounded,
                                size: 16,
                                color: Colors.red,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),

                      GestureDetector(
                        onTap: () => _showLogoutDialog(),
                        child: Container(
                          width: double.infinity,

                          padding: const EdgeInsets.all(18),

                          decoration: BoxDecoration(
                            color: Colors.red.withOpacity(.06),

                            borderRadius: BorderRadius.circular(22),

                            border: Border.all(
                              color: Colors.red.withOpacity(.12),
                            ),
                          ),

                          child: Row(
                            children: [
                              Container(
                                width: 52,
                                height: 52,

                                decoration: BoxDecoration(
                                  color: Colors.red.withOpacity(.05),

                                  borderRadius: BorderRadius.circular(16),
                                ),

                                child: const Icon(
                                  Icons.logout_outlined,
                                  color: Colors.red,
                                ),
                              ),

                              const SizedBox(width: 16),

                              const Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,

                                  children: [
                                    Text(
                                      "Logout",
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.textPrimary,
                                      ),
                                    ),

                                    SizedBox(height: 4),

                                    Text(
                                      "Logout form current device",
                                      style: TextStyle(
                                        fontSize: 13,
                                        color: AppColors.textSecondary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const Icon(
                                Icons.arrow_forward_ios_rounded,
                                size: 16,
                                color: Colors.red,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }

  /// ================= TILE =================

  Widget _modernTile({
    required IconData icon,
    required String title,
    required String subtitle,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
        margin: const EdgeInsets.only(bottom: 14),

        padding: const EdgeInsets.all(18),

        decoration: BoxDecoration(
          color: AppColors.white,

          borderRadius: BorderRadius.circular(24),

          border: Border.all(color: AppColors.border),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.03),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),

        child: Row(
          children: [
            Container(
              width: 54,
              height: 54,

              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(.08),

                borderRadius: BorderRadius.circular(16),
              ),

              child: Icon(icon, color: AppColors.primary),
            ),

            const SizedBox(width: 16),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    title,

                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    subtitle,

                    style: const TextStyle(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),

            const Icon(
              Icons.arrow_forward_ios_rounded,
              size: 16,
              color: AppColors.textSecondary,
            ),
          ],
        ),
      ),
    );
  }

  /// ================= MINI CARD =================

  Widget _miniInfoCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 18),

      decoration: BoxDecoration(
        color: const Color(0xFFF7F8F4),

        borderRadius: BorderRadius.circular(22),
      ),

      child: Column(
        children: [
          Icon(icon, color: AppColors.primary),

          const SizedBox(height: 12),

          Text(
            value,

            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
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

  /// ================= SHIMMER =================

  Widget _profileShimmer() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),

      child: Column(
        children: [
          const SizedBox(height: 20),

          Shimmer.fromColors(
            baseColor: Colors.grey.shade300,
            highlightColor: Colors.grey.shade100,

            child: Column(
              children: [
                CircleAvatar(radius: 46, backgroundColor: Colors.white),

                const SizedBox(height: 18),

                Container(
                  height: 18,
                  width: 140,

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),

                const SizedBox(height: 10),

                Container(
                  height: 14,
                  width: 200,

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),

                const SizedBox(height: 34),

                ...List.generate(4, (index) {
                  return Container(
                    height: 74,

                    margin: const EdgeInsets.only(bottom: 14),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(22),
                    ),
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// ================= DELETE DIALOG =================

  void _showDeleteDialog() {
    showDialog(
      context: context,
      barrierDismissible: true,

      builder: (_) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 24),

          child: Container(
            padding: const EdgeInsets.all(24),

            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(30),

              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(.08),
                  blurRadius: 30,
                  offset: const Offset(0, 12),
                ),
              ],
            ),

            child: Column(
              mainAxisSize: MainAxisSize.min,

              children: [
                /// ICON
                Container(
                  width: 74,
                  height: 74,

                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(.08),
                    shape: BoxShape.circle,
                  ),

                  child: const Icon(
                    Icons.delete_outline_rounded,
                    color: Colors.red,
                    size: 34,
                  ),
                ),

                const SizedBox(height: 22),

                /// TITLE
                const Text(
                  "Delete Account",
                  textAlign: TextAlign.center,

                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary,
                  ),
                ),

                const SizedBox(height: 12),

                /// DESCRIPTION
                const Text(
                  "This action will permanently remove your account and all associated vault data.",
                  textAlign: TextAlign.center,

                  style: TextStyle(
                    fontSize: 14,
                    height: 1.6,
                    color: AppColors.textSecondary,
                  ),
                ),

                const SizedBox(height: 28),

                /// BUTTONS
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          elevation: 0,

                          padding: const EdgeInsets.symmetric(vertical: 16),

                          side: BorderSide(color: AppColors.border),

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),

                        onPressed: () {
                          context.pop();
                        },

                        child: const Text(
                          "Cancel",

                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 14),

                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          foregroundColor: Colors.white,
                          elevation: 0,

                          padding: const EdgeInsets.symmetric(vertical: 16),

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),

                        onPressed: () {
                          context.pop();
                          context.read<ProfileCubit>().deleteAccount();
                        },

                        child: const Text(
                          "Delete",
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      barrierDismissible: true,

      builder: (_) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 24),

          child: Container(
            padding: const EdgeInsets.all(24),

            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(30),

              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(.08),
                  blurRadius: 30,
                  offset: const Offset(0, 12),
                ),
              ],
            ),

            child: Column(
              mainAxisSize: MainAxisSize.min,

              children: [
                /// ICON
                Container(
                  width: 74,
                  height: 74,

                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(.08),
                    shape: BoxShape.circle,
                  ),

                  child: const Icon(
                    Icons.delete_outline_rounded,
                    color: Colors.red,
                    size: 34,
                  ),
                ),

                const SizedBox(height: 22),

                /// TITLE
                const Text(
                  "Logout Account",
                  textAlign: TextAlign.center,

                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary,
                  ),
                ),

                const SizedBox(height: 12),

                /// DESCRIPTION
                const Text(
                  "You are about to log out of your account.\nYou will need to sign in again to access your vault.",
                  textAlign: TextAlign.center,

                  style: TextStyle(
                    fontSize: 14,
                    height: 1.6,
                    color: AppColors.textSecondary,
                  ),
                ),

                const SizedBox(height: 28),

                /// BUTTONS
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          elevation: 0,

                          padding: const EdgeInsets.symmetric(vertical: 16),

                          side: BorderSide(color: AppColors.border),

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),

                        onPressed: () {
                          context.pop();
                        },

                        child: const Text(
                          "Cancel",

                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 14),

                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          foregroundColor: Colors.white,
                          elevation: 0,

                          padding: const EdgeInsets.symmetric(vertical: 16),

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),

                        onPressed: () async {
                          await SecureStorageService.clearStorage();
                          context.go('/login');
                        },

                        child: const Text(
                          "Logout",
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /*
  void _showEditProfileSheet(String currentUsername) {
    final usernameController = TextEditingController(text: currentUsername);

    File? pickedImage;
    final picker = ImagePicker();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return Container(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 24,
                bottom: MediaQuery.of(context).viewInsets.bottom + 24,
              ),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 60,
                    height: 5,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(100),
                    ),
                  ),

                  const SizedBox(height: 24),

                  const Text(
                    "Edit Profile",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimary,
                    ),
                  ),

                  const SizedBox(height: 24),

                  /// IMAGE PICK
                  GestureDetector(
                    onTap: () async {
                      final picked = await picker.pickImage(
                        source: ImageSource.gallery,
                        imageQuality: 70,
                      );

                      if (picked != null) {
                        setSheetState(() {
                          pickedImage = File(picked.path);
                        });
                      }
                    },
                    child: CircleAvatar(
                      radius: 50,
                      backgroundImage: pickedImage != null
                          ? FileImage(pickedImage!)
                          : null,
                      child: pickedImage == null
                          ? const Icon(Icons.camera_alt)
                          : null,
                    ),
                  ),

                  const SizedBox(height: 24),

                  /// USERNAME
                  TextField(
                    controller: usernameController,
                    decoration: const InputDecoration(
                      labelText: "Username",
                      prefixIcon: Icon(Icons.person),
                    ),
                  ),

                  const SizedBox(height: 28),

                  /// SAVE
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: () {
                        final username = usernameController.text.trim();

                        if (username.isEmpty) return;

                        context.pop();

                        context.read<ProfileCubit>().updateProfile(
                          username: username,
                          email: "", // backend ignores this
                          profileImage: pickedImage,
                        );
                      },
                      child: const Text("Save Changes"),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

*/
}
