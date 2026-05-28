import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:vault_guard/core/widgets/app_snakbar.dart';
import 'package:vault_guard/features/dashboard/cubit/notication/profile_cubit.dart/profile_cubit.dart';
import 'package:vault_guard/features/dashboard/cubit/notication/profile_cubit.dart/profile_state.dart';
import 'package:vault_guard/main_exports.dart';

import '../../../core/constants/app_colors.dart';

class EditProfilePage extends StatefulWidget {
  final String username;
  final String email;
  final String? profileImage;

  const EditProfilePage({
    super.key,
    required this.username,
    required this.email,
    this.profileImage,
  });

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final picker = ImagePicker();

  File? selectedImage;

  late TextEditingController usernameController;
  late TextEditingController emailController;
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController bioController = TextEditingController();

  final TextEditingController streetController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController stateController = TextEditingController();
  final TextEditingController countryController = TextEditingController();
  final TextEditingController pincodeController = TextEditingController();

  String gender = "male";
  DateTime? dob;

  @override
  void initState() {
    super.initState();

    usernameController = TextEditingController(text: widget.username);
    emailController = TextEditingController(text: widget.email);
  }

  @override
  void dispose() {
    usernameController.dispose();
    emailController.dispose();
    mobileController.dispose();
    bioController.dispose();
    streetController.dispose();
    cityController.dispose();
    stateController.dispose();
    countryController.dispose();
    pincodeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileCubit, dynamic>(
      listener: (context, state) {
        if (state is ProfileUpdated) {
          // ScaffoldMessenger.of(
          //   context,
          // ).showSnackBar(SnackBar(content: Text(state.message)));

          context.showSnackbar(
            message: state.message,
            backgroundColor: Colors.green,
          );
          context.pop();
          // Navigator.pop(context);
        }

        if (state is ProfileFailure) {
          context.showSnackbar(
            message: state.error,
            backgroundColor: Colors.green,
          );
        }
      },
      builder: (context, state) {
        final isLoading = state is ProfileLoading;

        return Scaffold(
          backgroundColor: const Color(0xFFF6F8F3),

          /// ================= BODY =================
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 30),
              child: Column(
                children: [
                  /// APP BAR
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

                      const SizedBox(width: 16),

                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Text(
                              "Edit Profile",
                              style: TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.w800,
                                color: AppColors.textPrimary,
                              ),
                            ),

                            SizedBox(height: 4),

                            Text(
                              "Update profile details",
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

                  const SizedBox(height: 15),
                  Stack(
                    children: [
                      Column(
                        children: [
                          _profileHeader(),
                          const SizedBox(height: 20),

                          _section("Basic Info", [
                            _field("Username", usernameController),
                            _field("Email", emailController),
                            _field("Mobile", mobileController),
                          ]),

                          _section("About", [_field("Bio", bioController)]),

                          _section("Gender & DOB", [
                            _dropdownGender(),
                            _dobPicker(),
                          ]),

                          _section("Address", [
                            _field("Street", streetController),
                            _field("City", cityController),
                            _field("State", stateController),
                            _field("Country", countryController),
                            _field("Pincode", pincodeController),
                          ]),
                        ],
                      ),

                      /// ================= FIXED SAVE BUTTON =================
                      Positioned(
                        left: 16,
                        right: 16,
                        bottom: 16,
                        child: SizedBox(
                          height: 55,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            onPressed: isLoading
                                ? null
                                : () {
                                    context.read<ProfileCubit>().updateProfile(
                                      username: usernameController.text.trim(),
                                      email: emailController.text.trim(),
                                      profileImage: selectedImage,
                                    );
                                  },
                            child: isLoading
                                ? const CircularProgressIndicator(
                                    color: Colors.white,
                                  )
                                : const Text(
                                    "Save Changes",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // ================= HEADER =================
  Widget _profileHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: () async {
              final picked = await picker.pickImage(
                source: ImageSource.gallery,
                imageQuality: 70,
              );

              if (picked != null) {
                setState(() {
                  selectedImage = File(picked.path);
                });
              }
            },
            child: CircleAvatar(
              radius: 50,
              backgroundImage: selectedImage != null
                  ? FileImage(selectedImage!)
                  : (widget.profileImage != null &&
                        widget.profileImage!.isNotEmpty)
                  ? NetworkImage(widget.profileImage!)
                  : null,
              child:
                  selectedImage == null &&
                      (widget.profileImage == null ||
                          widget.profileImage!.isEmpty)
                  ? const Icon(Icons.camera_alt, size: 28)
                  : null,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            widget.username,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Text(widget.email, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  // ================= SECTION =================
  Widget _section(String title, List<Widget> children) {
    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 12),
          ...children,
        ],
      ),
    );
  }

  // ================= FIELD =================
  Widget _field(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: const Color(0xFFF7F8F4),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  // ================= GENDER =================
  Widget _dropdownGender() {
    return DropdownButtonFormField<String>(
      value: gender,
      items: const [
        DropdownMenuItem(value: "male", child: Text("Male")),
        DropdownMenuItem(value: "female", child: Text("Female")),
        DropdownMenuItem(value: "other", child: Text("Other")),
      ],
      onChanged: (value) {
        setState(() => gender = value!);
      },
      decoration: const InputDecoration(labelText: "Gender"),
    );
  }

  // ================= DOB =================
  Widget _dobPicker() {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(
        dob == null ? "Select Date of Birth" : dob.toString().split(" ")[0],
      ),
      trailing: const Icon(Icons.calendar_today),
      onTap: () async {
        final picked = await showDatePicker(
          context: context,
          firstDate: DateTime(1900),
          lastDate: DateTime.now(),
        );

        if (picked != null) {
          setState(() => dob = picked);
        }
      },
    );
  }
}
