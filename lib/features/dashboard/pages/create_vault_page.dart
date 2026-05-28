import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:local_auth/local_auth.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../../app.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/permission_handler.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_snakbar.dart';
import '../../../core/widgets/app_text_feild.dart';
import '../../auth/cubit/login_response_model.dart';
import '../cubit/user_cubit/user_cubit.dart';
import '../cubit/user_cubit/user_state.dart';
import '../cubit/valut_cubit/vault_cubit.dart';

import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:photo_view/photo_view.dart';

class CreateVaultPage extends StatefulWidget {
  const CreateVaultPage({super.key});

  @override
  State<CreateVaultPage> createState() => _CreateVaultPageState();
}

class _CreateVaultPageState extends State<CreateVaultPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  late TextEditingController _otpController;
  late TextEditingController _latitudeController;
  late TextEditingController _longitudeController;

  late TextEditingController _radiusController;
  String _selectedNomineeId = '';
  String? _selectedNomineeEmail;
  List<UserModel> _users = [];

  String _vaultType = 'public';
  String? _unlockMethod;
  String? selectedAddress;
  DateTime? _unlockDate;
  double? selectedLat;
  double? selectedLng;
  final ImagePicker _picker = ImagePicker();
  List<String> _selectedFiles = [];

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();
    _descriptionController = TextEditingController();
    _otpController = TextEditingController();
    _latitudeController = TextEditingController();
    _longitudeController = TextEditingController();
    _radiusController = TextEditingController();

    context.read<UserCubit>().getAllUsers();
  }

  // @override
  // void didChangeDependencies() {
  //   super.didChangeDependencies();
  //   routeObserver.subscribe(this, ModalRoute.of(context)! as PageRoute);
  // }

  // @override
  // void didPopNext() {
  //   // 👇 triggers when coming back to Home
  //   context.read<VaultCubit>().getMyVaults();
  // }

  @override
  void dispose() {
    // routeObserver.unsubscribe(this);
    _titleController.dispose();
    _descriptionController.dispose();
    _otpController.dispose();
    _latitudeController.dispose();
    _longitudeController.dispose();
    _radiusController.dispose();
    super.dispose();
  }

  Future<void> _selectDateTime(BuildContext context) async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (date == null) return;

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (time == null) return;

    final selectedDateTime = DateTime(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    );

    setState(() {
      _unlockDate = selectedDateTime;
    });

    debugPrint('Selected Local Time : $_unlockDate');
    debugPrint('UTC Time To Send    : ${_unlockDate!.toUtc()}');
  }

  void _openNomineeBottomSheet(BuildContext context) {
    final state = context.read<UserCubit>().state;

    if (state is! UserLoaded) return;

    final users = state.users;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) {
        return _NomineePickerSheet(
          users: users,
          onSelect: (user) {
            setState(() {
              _selectedNomineeId = user.id;
              _selectedNomineeEmail = user.email;

              debugPrint("SELected Nomineed ${_selectedNomineeId}");
            });
          },
        );
      },
    );
  }

  Future<void> _pickImages() async {
    try {
      final List<XFile> images = await _picker.pickMultiImage(imageQuality: 80);

      if (images.isEmpty) return;

      setState(() {
        for (final image in images) {
          if (!_selectedFiles.contains(image.path) &&
              _selectedFiles.length < 5) {
            _selectedFiles.add(image.path);
          }
        }
      });
    } catch (e) {
      if (!mounted) return;
      context.showSnackbar(
        message: e.toString(),
        backgroundColor: AppColors.danger,
      );
      throw Exception(e);
    }
  }

  void showImagePreview(String imagePath, BuildContext content) {
    showDialog(
      context: context,
      builder: (_) {
        return Dialog(
          backgroundColor: Colors.black,
          insetPadding: const EdgeInsets.all(10),
          child: Stack(
            children: [
              SizedBox(
                height: 500,
                width: double.infinity,
                child: PhotoView(imageProvider: FileImage(File(imagePath))),
              ),

              Positioned(
                top: 10,
                right: 10,
                child: IconButton(
                  onPressed: () {
                    context.pop();
                  },
                  icon: const Icon(Icons.close, color: Colors.white),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      // appBar: AppBar(
      //   backgroundColor: Colors.white,
      //   foregroundColor: AppColors.textPrimary,
      //   elevation: 0,
      //   title: const Text('Create Vault'),
      //   centerTitle: true,
      // ),

      /*
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Vault Details',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 16),
              AppTextField(
                controller: _titleController,
                hintText: 'Vault Title',
                prefixIcon: const Icon(Icons.label_outline),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a vault title';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              AppTextField(
                controller: _descriptionController,
                hintText: 'Description (Optional)',
                prefixIcon: const Icon(Icons.description_outlined),
                maxLines: 3,
              ),
              const SizedBox(height: 24),
              const Text(
                'Vault Type',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: _vaultType == 'public'
                              ? AppColors.primary
                              : AppColors.border,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () {
                            setState(() => _vaultType = 'public');
                          },
                          borderRadius: BorderRadius.circular(12),
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              children: [
                                Icon(
                                  Icons.public,
                                  color: _vaultType == 'public'
                                      ? AppColors.primary
                                      : AppColors.textSecondary,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Public',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    color: _vaultType == 'public'
                                        ? AppColors.primary
                                        : AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: _vaultType == 'private'
                              ? AppColors.primary
                              : AppColors.border,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () {
                            setState(() => _vaultType = 'private');
                          },
                          borderRadius: BorderRadius.circular(12),
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              children: [
                                Icon(
                                  Icons.lock,
                                  color: _vaultType == 'private'
                                      ? AppColors.primary
                                      : AppColors.textSecondary,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Private',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    color: _vaultType == 'private'
                                        ? AppColors.primary
                                        : AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              if (_vaultType == 'private') ...[
                const SizedBox(height: 24),
                const Text(
                  'Security Options',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: _unlockMethod,
                  hint: const Text('Select unlock method'),
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    prefixIcon: const Icon(Icons.security),
                  ),
                  items: const [
                    DropdownMenuItem(value: 'otp', child: Text('OTP')),
                    DropdownMenuItem(
                      value: 'biometric',
                      child: Text('Biometric'),
                    ),
                    DropdownMenuItem(
                      value: 'location',
                      child: Text('Location-Based'),
                    ),
                  ],
                  onChanged: (value) {
                    setState(() => _unlockMethod = value);
                  },
                ),
                if (_unlockMethod == 'location') ...[
                  const SizedBox(height: 12),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _getCurrentLocation,
                      icon: const Icon(Icons.my_location),
                      label: const Text("Use Current Location"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  AppTextField(
                    controller: _latitudeController,
                    hintText: 'Latitude',
                    keyboardType: TextInputType.number,
                    prefixIcon: const Icon(Icons.location_on_outlined),
                  ),
                  const SizedBox(height: 12),
                  AppTextField(
                    controller: _longitudeController,
                    hintText: 'Longitude',
                    keyboardType: TextInputType.number,
                    prefixIcon: const Icon(Icons.location_on_outlined),
                  ),
                  const SizedBox(height: 12),
                  AppTextField(
                    controller: _radiusController,
                    hintText: 'Radius (meters)',
                    keyboardType: TextInputType.number,
                    prefixIcon: const Icon(Icons.straighten),
                  ),
                ],
              ],

              const SizedBox(height: 24),
              GestureDetector(
                onTap: () {
                  _openNomineeBottomSheet(context);
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 16,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.person_outline,
                        color: AppColors.textSecondary,
                      ),
                      const SizedBox(width: 12),

                      Expanded(
                        child: Text(
                          _selectedNomineeEmail ?? "Select Nominee",
                          style: TextStyle(
                            color: _selectedNomineeEmail == null
                                ? AppColors.textSecondary
                                : AppColors.textPrimary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),

                      const Icon(Icons.keyboard_arrow_down_rounded),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Unlock Date',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              InkWell(
                onTap: () => _selectDateTime(context),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 16,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.border),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.calendar_today_outlined),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          _unlockDate == null
                              ? 'Select unlock date & time'
                              : DateFormat(
                                  'dd MMM yyyy • hh:mm a',
                                ).format(_unlockDate!),
                          style: TextStyle(
                            color: _unlockDate == null
                                ? AppColors.textSecondary
                                : AppColors.textPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Files',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.border),
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.white,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Selected: ${_selectedFiles.length}/5 files',
                          style: const TextStyle(fontWeight: FontWeight.w500),
                        ),
                        ElevatedButton.icon(
                          onPressed: _pickImages,
                          icon: const Icon(Icons.add),
                          label: const Text('Add Files'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    if (_selectedFiles.isNotEmpty) ...[
                      const SizedBox(height: 16),

                      SizedBox(
                        height: 90,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: _selectedFiles.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(width: 12),
                          itemBuilder: (context, index) {
                            final imagePath = _selectedFiles[index];

                            return Stack(
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    _showImagePreview(imagePath);
                                  },
                                  child: Container(
                                    width: 90,
                                    height: 90,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: AppColors.border,
                                      ),
                                    ),
                                    clipBehavior: Clip.antiAlias,
                                    child: Image.file(
                                      File(imagePath),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),

                                Positioned(
                                  top: 4,
                                  right: 4,
                                  child: GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        _selectedFiles.removeAt(index);
                                      });
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.all(4),
                                      decoration: const BoxDecoration(
                                        color: Colors.black87,
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(
                                        Icons.close,
                                        color: Colors.white,
                                        size: 16,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 32),
              BlocConsumer<VaultCubit, VaultState>(
                listener: (context, state) {
                  if (state is VaultCreated) {
                    context.showSnackbar(
                      message: state.message,
                      backgroundColor: AppColors.success,
                    );
                    context.go('/home');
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
                    title: 'Create Vault',
                    isLoading: state is VaultLoading,
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        if (_unlockDate == null) {
                          context.showSnackbar(
                            message: 'Please select an unlock date',
                            backgroundColor: AppColors.danger,
                          );
                          return;
                        }

                        if (_selectedNomineeId.isEmpty) {
                          context.showSnackbar(
                            message: 'Please select an Nominee',
                            backgroundColor: AppColors.danger,
                          );
                          return;
                        }

                        if (_vaultType == 'private' && _unlockMethod == null) {
                          context.showSnackbar(
                            message: 'Please select an unlock method',
                            backgroundColor: AppColors.danger,
                          );
                          return;
                        }

                        if (_selectedFiles.isEmpty) {
                          context.showSnackbar(
                            message: 'Please add at least one file',
                            backgroundColor: AppColors.danger,
                          );
                          return;
                        }

                        if (_unlockMethod == 'biometric') {
                          final auth = LocalAuthentication();

                          try {
                            final authenticated = await auth.authenticate(
                              localizedReason:
                                  'Verify your fingerprint to create vault',
                              options: const AuthenticationOptions(
                                biometricOnly: true,
                                stickyAuth: true,
                              ),
                            );

                            if (!authenticated) {
                              context.showSnackbar(
                                message: 'Fingerprint verification failed',
                                backgroundColor: AppColors.danger,
                              );
                              return;
                            }
                          } catch (e) {
                            context.showSnackbar(
                              message: e.toString(),
                              backgroundColor: AppColors.danger,
                            );
                            return;
                          }
                        }

                        context.read<VaultCubit>().createVault(
                          title: _titleController.text.trim(),
                          description:
                              _descriptionController.text.trim().isEmpty
                              ? null
                              : _descriptionController.text.trim(),
                          vaultType: _vaultType,
                          unlockMethod: _vaultType == 'private'
                              ? _unlockMethod
                              : null,
                          nomineeUserId: _selectedNomineeId,
                          unlockDate: _unlockDate!.toUtc(),
                          filePaths: _selectedFiles,
                          latitude: _unlockMethod == 'location'
                              ? double.tryParse(_latitudeController.text)
                              : null,
                          longitude: _unlockMethod == 'location'
                              ? double.tryParse(_longitudeController.text)
                              : null,
                          radiusInMeters: _unlockMethod == 'location'
                              ? int.tryParse(_radiusController.text)
                              : null,
                        );
                      }
                    },
                  );
                },
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      */
      body: SingleChildScrollView(
        child: SafeArea(
          child: Container(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 30),

            color: const Color(0xFFF5F6FA),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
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
                            "Create Vault",
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textPrimary,
                            ),
                          ),

                          SizedBox(height: 4),

                          Text(
                            "Secure your files safely",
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
                SizedBox(
                  width: double.infinity,
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// HEADER
                        // _sectionCard(
                        //   child: Row(
                        //     children: const [
                        //       Icon(Icons.lock, size: 28),
                        //       SizedBox(width: 12),
                        //       Column(
                        //         crossAxisAlignment: CrossAxisAlignment.start,
                        //         children: [
                        //           Text(
                        //             "Create Vault",
                        //             style: TextStyle(
                        //               fontSize: 18,
                        //               fontWeight: FontWeight.bold,
                        //             ),
                        //           ),
                        //           SizedBox(height: 4),
                        //           Text(
                        //             "Secure your files safely",
                        //             style: TextStyle(
                        //               color: Colors.grey,
                        //               fontSize: 12,
                        //             ),
                        //           ),
                        //         ],
                        //       ),
                        //     ],
                        //   ),
                        // ),
                        const SizedBox(height: 16),

                        /// VAULT DETAILS
                        _sectionCard(
                          title: "Vault Details",
                          children: [
                            AppTextField(
                              controller: _titleController,
                              hintText: 'Vault Title',
                              prefixIcon: const Icon(Icons.title),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter vault title';
                                }
                                return null;
                              },
                            ),

                            const SizedBox(height: 12),

                            AppTextField(
                              controller: _descriptionController,
                              hintText: 'Description (optional)',
                              prefixIcon: const Icon(Icons.description),
                              maxLines: 3,
                            ),
                          ],
                        ),

                        const SizedBox(height: 16),

                        /// VAULT TYPE
                        _sectionCard(
                          title: "Vault Type",
                          children: [
                            Row(
                              children: [
                                _chip(
                                  "Public",
                                  _vaultType == "public",
                                  Icons.public,
                                  () {
                                    setState(() {
                                      _vaultType = "public";
                                      _unlockMethod = null;
                                    });
                                  },
                                ),

                                const SizedBox(width: 10),

                                _chip(
                                  "Private",
                                  _vaultType == "private",
                                  Icons.lock,
                                  () {
                                    setState(() {
                                      _vaultType = "private";
                                    });
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),

                        const SizedBox(height: 16),

                        /// SECURITY
                        if (_vaultType == "private")
                          _sectionCard(
                            title: "Security Method",
                            children: [
                              DropdownButtonFormField<String>(
                                value: _unlockMethod,
                                hint: const Text("Select unlock method"),
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: Colors.grey.shade100,
                                  prefixIcon: const Icon(Icons.security),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                                items: const [
                                  DropdownMenuItem(
                                    value: "otp",
                                    child: Text("OTP"),
                                  ),
                                  DropdownMenuItem(
                                    value: "biometric",
                                    child: Text("Biometric"),
                                  ),
                                  DropdownMenuItem(
                                    value: "location",
                                    child: Text("Location"),
                                  ),
                                ],
                                onChanged: (v) {
                                  setState(() {
                                    _unlockMethod = v;
                                  });
                                },
                              ),

                              /// LOCATION UI
                              if (_unlockMethod == 'location') ...[
                                const SizedBox(height: 16),

                                SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton.icon(
                                    onPressed: _getCurrentLocation,
                                    icon: const Icon(Icons.my_location),
                                    label: const Text("Use Current Location"),
                                  ),
                                ),

                                const SizedBox(height: 16),

                                // AppTextField(
                                //   controller: _latitudeController,
                                //   hintText: 'Latitude',
                                //   keyboardType: TextInputType.number,
                                //   prefixIcon: const Icon(
                                //     Icons.location_on_outlined,
                                //   ),
                                // ),

                                // const SizedBox(height: 12),

                                // AppTextField(
                                //   controller: _longitudeController,
                                //   hintText: 'Longitude',
                                //   keyboardType: TextInputType.number,
                                //   prefixIcon: const Icon(
                                //     Icons.location_on_outlined,
                                //   ),
                                // ),
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade100,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    selectedAddress ?? "No location selected",
                                    style: const TextStyle(fontSize: 14),
                                  ),
                                ),
                                const SizedBox(height: 12),

                                AppTextField(
                                  controller: _radiusController,
                                  hintText: 'Radius (meters)',
                                  keyboardType: TextInputType.number,
                                  prefixIcon: const Icon(Icons.straighten),
                                ),
                              ],
                            ],
                          ),

                        const SizedBox(height: 16),

                        /// NOMINEE
                        _sectionCard(
                          title: "Nominee",
                          children: [
                            InkWell(
                              onTap: () => _openNomineeBottomSheet(context),
                              child: Container(
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade100,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(Icons.person_outline),

                                    const SizedBox(width: 10),

                                    Expanded(
                                      child: Text(
                                        _selectedNomineeEmail ??
                                            "Select nominee",
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),

                                    const Icon(Icons.arrow_drop_down),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 16),

                        /// DATE
                        _sectionCard(
                          title: "Unlock Date",
                          children: [
                            InkWell(
                              onTap: () => _selectDateTime(context),
                              child: Container(
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade100,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(Icons.calendar_today),

                                    const SizedBox(width: 10),

                                    Expanded(
                                      child: Text(
                                        _unlockDate == null
                                            ? "Select date & time"
                                            : DateFormat(
                                                'dd MMM yyyy • hh:mm a',
                                              ).format(_unlockDate!),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 16),

                        /// FILES
                        _sectionCard(
                          title: "Files",
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("${_selectedFiles.length}/5 selected"),

                                TextButton.icon(
                                  onPressed: _pickImages,
                                  icon: const Icon(Icons.add),
                                  label: const Text("Add"),
                                ),
                              ],
                            ),

                            const SizedBox(height: 10),

                            if (_selectedFiles.isNotEmpty)
                              Wrap(
                                spacing: 10,
                                runSpacing: 10,
                                children: _selectedFiles.map((file) {
                                  return Stack(
                                    children: [
                                      GestureDetector(
                                        onTap: () =>
                                            showImagePreview(file, context),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          child: Image.file(
                                            File(file),
                                            width: 75,
                                            height: 75,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),

                                      Positioned(
                                        right: 0,
                                        top: 0,
                                        child: GestureDetector(
                                          onTap: () {
                                            setState(() {
                                              _selectedFiles.remove(file);
                                            });
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.all(2),
                                            decoration: const BoxDecoration(
                                              color: Colors.black,
                                              shape: BoxShape.circle,
                                            ),
                                            child: const Icon(
                                              Icons.close,
                                              size: 16,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  );
                                }).toList(),
                              ),
                          ],
                        ),

                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(color: Color(0xFFF5F6FA)),
          child: BlocConsumer<VaultCubit, VaultState>(
            listener: (context, state) {
              if (state is VaultCreated) {
                context.showSnackbar(
                  message: state.message,
                  backgroundColor: AppColors.success,
                );

                context.go('/home');

                if (mounted) {
                  context.read<VaultCubit>().getMyVaults();
                }
              }

              if (state is VaultFailure) {
                context.showSnackbar(
                  message: state.error,
                  backgroundColor: AppColors.danger,
                );
              }
            },

            builder: (context, state) {
              return SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),

                  onPressed: state is VaultLoading ? null : _submitVault,

                  child: state is VaultLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text(
                          "Create Vault",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  // Widget _sectionCard({
  //   String? title,
  //   required List<Widget> children,
  //   Widget? child,
  // }) {
  //   return Container(
  //     width: double.infinity,
  //     padding: const EdgeInsets.all(16),
  //     decoration: BoxDecoration(
  //       color: Colors.white,
  //       borderRadius: BorderRadius.circular(18),
  //     ),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         if (title != null) ...[
  //           Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
  //           const SizedBox(height: 12),
  //         ],
  //         if (child != null) child,
  //         ...children,
  //       ],
  //     ),
  //   );
  // }
  Widget _sectionCard({String? title, List<Widget>? children, Widget? child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) ...[
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 14),
          ],

          if (child != null) child,

          if (children != null) ...children,
        ],
      ),
    );
  }

  Future<void> _submitVault() async {
    if (_titleController.text.trim().isEmpty) {
      context.showSnackbar(
        message: 'Please enter vault title',
        backgroundColor: AppColors.danger,
      );
      return;
    }

    if (_unlockDate == null) {
      context.showSnackbar(
        message: 'Please select unlock date',
        backgroundColor: AppColors.danger,
      );
      return;
    }

    // if (_selectedNomineeId.isEmpty) {
    //   context.showSnackbar(
    //     message: 'Please select nominee',
    //     backgroundColor: AppColors.danger,
    //   );
    //   return;
    // }

    if (_selectedFiles.isEmpty) {
      context.showSnackbar(
        message: 'Please add at least one file',
        backgroundColor: AppColors.danger,
      );
      return;
    }

    if (_vaultType == 'private' && _unlockMethod == null) {
      context.showSnackbar(
        message: 'Please select security method',
        backgroundColor: AppColors.danger,
      );
      return;
    }

    /// biometric verification
    if (_unlockMethod == 'biometric') {
      final auth = LocalAuthentication();

      try {
        final authenticated = await auth.authenticate(
          localizedReason: 'Verify fingerprint to create vault',
          options: const AuthenticationOptions(
            biometricOnly: true,
            stickyAuth: true,
          ),
        );

        if (!authenticated) {
          context.showSnackbar(
            message: 'Biometric authentication failed',
            backgroundColor: AppColors.danger,
          );
          return;
        }
      } catch (e) {
        context.showSnackbar(
          message: e.toString(),
          backgroundColor: AppColors.danger,
        );
        return;
      }
    }

    /// location validation
    if (_unlockMethod == 'location') {
      if (_latitudeController.text.isEmpty ||
          _longitudeController.text.isEmpty ||
          _radiusController.text.isEmpty) {
        context.showSnackbar(
          message: 'Please provide location details',
          backgroundColor: AppColors.danger,
        );
        return;
      }
    }

    context.read<VaultCubit>().createVault(
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim().isEmpty
          ? null
          : _descriptionController.text.trim(),
      vaultType: _vaultType,
      unlockMethod: _vaultType == 'private' ? _unlockMethod : null,
      nomineeUserId: _selectedNomineeId,
      unlockDate: _unlockDate!.toUtc(),
      filePaths: _selectedFiles,
      latitude: _unlockMethod == 'location'
          ? double.tryParse(_latitudeController.text)
          : null,
      longitude: _unlockMethod == 'location'
          ? double.tryParse(_longitudeController.text)
          : null,
      radiusInMeters: _unlockMethod == 'location'
          ? int.tryParse(_radiusController.text)
          : null,
    );
  }

  Widget _chip(String label, bool selected, IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? Colors.black : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: selected ? Colors.white : Colors.black),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(color: selected ? Colors.white : Colors.black),
            ),
          ],
        ),
      ),
    );
  }

  // Future<void> _getCurrentLocation() async {
  //   try {
  //     bool serviceEnabled = await Geolocator.isLocationServiceEnabled();

  //     if (!serviceEnabled) {
  //       await _showLocationServiceDialog();
  //       return;
  //     }

  //     LocationPermission permission = await Geolocator.checkPermission();

  //     if (permission == LocationPermission.denied) {
  //       permission = await Geolocator.requestPermission();

  //       if (permission == LocationPermission.denied) {
  //         await _showPermissionDeniedDialog();
  //         return;
  //       }
  //     }

  //     if (permission == LocationPermission.deniedForever) {
  //       await _showLocationSettingsDialog();
  //       return;
  //     }

  //     final position = await Geolocator.getCurrentPosition(
  //       desiredAccuracy: LocationAccuracy.high,
  //     );

  //     setState(() {
  //       _latitudeController.text = position.latitude.toStringAsFixed(6);

  //       _longitudeController.text = position.longitude.toStringAsFixed(6);

  //       if (_radiusController.text.isEmpty) {
  //         _radiusController.text = "100";
  //       }
  //     });

  //     context.showSnackbar(
  //       message: 'Location fetched successfully',
  //       backgroundColor: AppColors.success,
  //     );
  //   } catch (e) {
  //     context.showSnackbar(
  //       message: e.toString(),
  //       backgroundColor: AppColors.danger,
  //     );
  //   }
  // }

  Future<void> _getCurrentLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) return;

      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) return;
      }

      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      selectedLat = position.latitude;
      selectedLng = position.longitude;

      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      final place = placemarks.first;

      setState(() {
        _latitudeController.text = selectedLat.toString();
        _longitudeController.text = selectedLng.toString();
        selectedAddress =
            "${place.name}, ${place.subLocality}, ${place.locality}, ${place.administrativeArea}";
      });
    } catch (e) {
      setState(() {
        selectedAddress = "Failed to get location";
      });
    }
  }

  Future<void> _showPermissionDeniedDialog() async {
    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Location Permission Needed'),
        content: const Text(
          'This vault uses location-based unlocking. Please allow location access.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              context.pop();

              LocationPermission permission =
                  await Geolocator.requestPermission();

              if (permission == LocationPermission.deniedForever) {
                await _showLocationSettingsDialog();
              } else if (permission == LocationPermission.whileInUse ||
                  permission == LocationPermission.always) {
                _getCurrentLocation();
              }
            },
            child: const Text('Allow'),
          ),
        ],
      ),
    );
  }

  Future<void> _showLocationSettingsDialog() async {
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('Permission Required'),
        content: const Text(
          'Location permission has been permanently denied.\n\nPlease enable it from App Settings.',
        ),
        actions: [
          ElevatedButton(
            onPressed: () async {
              context.pop();
              await openAppSettings();
            },
            child: const Text('Open Settings'),
          ),
        ],
      ),
    );
  }

  Future<void> _showLocationServiceDialog() async {
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('Location Service Disabled'),
        content: const Text('Please enable GPS/Location services to continue.'),
        actions: [
          ElevatedButton(
            onPressed: () async {
              context.pop();
              await Geolocator.openLocationSettings();
            },
            child: const Text('Enable Location'),
          ),
        ],
      ),
    );
  }
}

class _NomineePickerSheet extends StatefulWidget {
  final List users;
  final Function(dynamic user) onSelect;

  const _NomineePickerSheet({required this.users, required this.onSelect});

  @override
  State<_NomineePickerSheet> createState() => _NomineePickerSheetState();
}

class _NomineePickerSheetState extends State<_NomineePickerSheet> {
  List filteredUsers = [];
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    filteredUsers = widget.users;
  }

  void _search(String query) {
    setState(() {
      filteredUsers = widget.users.where((user) {
        final name = user.username.toLowerCase();
        final email = user.email.toLowerCase();
        final q = query.toLowerCase();

        return name.contains(q) || email.contains(q);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "Select Nominee",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),

            const SizedBox(height: 12),

            // 🔍 SEARCH FIELD
            TextField(
              controller: _searchController,
              onChanged: _search,
              decoration: InputDecoration(
                hintText: "Search by name or email",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey.shade100,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 12),

            // LIST
            Flexible(
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: filteredUsers.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final user = filteredUsers[index];

                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.person),
                    title: Text(
                      user.username,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(user.email),
                    onTap: () {
                      widget.onSelect(user);
                      context.pop();
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
