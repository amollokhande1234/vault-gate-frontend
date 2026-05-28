// import 'package:flutter/material.dart';
// import 'package:get_storage/get_storage.dart';
// import 'package:local_auth/local_auth.dart';
// import 'package:vault_guard/core/widgets/app_snakbar.dart';

// import '../../../core/constants/app_colors.dart';

// class SecuritySettingsPage extends StatefulWidget {
//   const SecuritySettingsPage({super.key});

//   @override
//   State<SecuritySettingsPage> createState() => _SecuritySettingsPageState();
// }

// class _SecuritySettingsPageState extends State<SecuritySettingsPage> {
//   final LocalAuthentication _auth = LocalAuthentication();
//   final GetStorage _storage = GetStorage();

//   bool biometricEnabled = false;
//   bool deviceSupportsBiometric = false;

//   @override
//   void initState() {
//     super.initState();

//     _loadSettings();
//     _checkBiometricSupport();
//   }

//   Future<void> _loadSettings() async {
//     setState(() {
//       biometricEnabled = _storage.read<bool>('biometric_enabled') ?? false;
//     });
//   }

//   Future<void> _checkBiometricSupport() async {
//     try {
//       final supported = await _auth.isDeviceSupported();
//       final available = await _auth.canCheckBiometrics;

//       setState(() {
//         deviceSupportsBiometric = supported && available;
//       });
//     } catch (_) {}
//   }

//   Future<void> _toggleBiometric(bool value) async {
//     try {
//       final supported = await _auth.isDeviceSupported();
//       final available = await _auth.canCheckBiometrics;

//       if (!supported || !available) {
//         _showMessage(
//           'Fingerprint authentication is not available on this device',
//         );
//         return;
//       }

//       final authenticated = await _auth.authenticate(
//         localizedReason: 'Authenticate to enable fingerprint security',
//         options: const AuthenticationOptions(
//           biometricOnly: true,
//           stickyAuth: true,
//         ),
//       );

//       if (!authenticated) {
//         _showMessage('Authentication cancelled');
//         return;
//       }

//       await _storage.write('biometric_enabled', value);

//       setState(() {
//         biometricEnabled = value;
//       });

//       _showMessage(
//         value
//             ? 'Fingerprint security enabled'
//             : 'Fingerprint security disabled',
//       );
//     } catch (e) {
//       _showMessage(e.toString());
//     }
//   }

//   void _showMessage(String message) {
//     // ScaffoldMessenger.of(
//     //   context,
//     // ).showSnackBar(SnackBar(content: Text(message)));
//     context.showSnackbar(
//       message: message.split('Exception:').last,
//       backgroundColor: AppColors.success,
//     );
//     throw Exception(message);
//   }

//   Widget _tile({
//     required IconData icon,
//     required String title,
//     String? subtitle,
//     Widget? trailing,
//     VoidCallback? onTap,
//   }) {
//     return Card(
//       margin: const EdgeInsets.only(bottom: 12),
//       elevation: 0,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(14),
//         side: BorderSide(color: AppColors.border),
//       ),
//       child: ListTile(
//         onTap: onTap,
//         leading: Icon(icon, color: AppColors.primary),
//         title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
//         subtitle: subtitle != null ? Text(subtitle) : null,
//         trailing: trailing,
//       ),
//     );
//   }

//   Future<void> _testFingerprint() async {
//     try {
//       final bool authenticated = await _auth.authenticate(
//         localizedReason: 'Authenticate using fingerprint',
//         options: const AuthenticationOptions(
//           biometricOnly: true,
//           stickyAuth: true,
//         ),
//       );

//       if (authenticated) {
//         _showMessage('Fingerprint verified successfully');
//       } else {
//         _showMessage('Fingerprint verification failed');
//       }
//     } catch (e) {
//       _showMessage(e.toString());
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       appBar: AppBar(
//         elevation: 0,
//         backgroundColor: Colors.white,
//         foregroundColor: AppColors.textPrimary,
//         title: const Text('Security Settings'),
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           children: [
//             Container(
//               padding: const EdgeInsets.all(18),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(16),
//                 border: Border.all(color: AppColors.border),
//               ),
//               child: Column(
//                 children: [
//                   Icon(Icons.security, size: 50, color: AppColors.primary),
//                   const SizedBox(height: 12),
//                   const Text(
//                     "Security Center",
//                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
//                   ),
//                   const SizedBox(height: 6),
//                   Text(
//                     "Manage biometric authentication and app security.",
//                     textAlign: TextAlign.center,
//                     style: TextStyle(color: AppColors.textSecondary),
//                   ),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 20),

//             Card(
//               elevation: 0,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(14),
//                 side: BorderSide(color: AppColors.border),
//               ),
//               child: SwitchListTile(
//                 secondary: const Icon(Icons.fingerprint),
//                 title: const Text(
//                   "Fingerprint Authentication",
//                   style: TextStyle(fontWeight: FontWeight.w600),
//                 ),
//                 subtitle: Text(biometricEnabled ? "Enabled" : "Disabled"),
//                 value: biometricEnabled,
//                 activeColor: AppColors.primary,
//                 onChanged: _toggleBiometric,
//               ),
//             ),

//             const SizedBox(height: 12),

//             _tile(
//               icon: Icons.verified_user,
//               title: "Device Security Status",
//               subtitle: deviceSupportsBiometric
//                   ? "Protected"
//                   : "Biometric Not Available",
//               trailing: Icon(
//                 deviceSupportsBiometric
//                     ? Icons.check_circle
//                     : Icons.error_outline,
//                 color: deviceSupportsBiometric ? Colors.green : Colors.orange,
//               ),
//             ),

//             _tile(
//               icon: Icons.touch_app,
//               title: "Test Fingerprint",
//               subtitle: "Verify biometric authentication",
//               trailing: const Icon(Icons.arrow_forward_ios, size: 16),
//               onTap: _testFingerprint,
//             ),

//             const SizedBox(height: 20),

//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(16),
//               decoration: BoxDecoration(
//                 color: AppColors.primary.withOpacity(.08),
//                 borderRadius: BorderRadius.circular(14),
//               ),
//               child: const Row(
//                 children: [
//                   Icon(Icons.info_outline),
//                   SizedBox(width: 12),
//                   Expanded(
//                     child: Text(
//                       'Fingerprint authentication adds an extra layer of protection before accessing sensitive vault data.',
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:local_auth/local_auth.dart';
import 'package:vault_guard/core/widgets/app_snakbar.dart';
import 'package:vault_guard/main_exports.dart';

import '../../../core/constants/app_colors.dart';

class SecuritySettingsPage extends StatefulWidget {
  const SecuritySettingsPage({super.key});

  @override
  State<SecuritySettingsPage> createState() => _SecuritySettingsPageState();
}

class _SecuritySettingsPageState extends State<SecuritySettingsPage> {
  final LocalAuthentication _auth = LocalAuthentication();

  final GetStorage _storage = GetStorage();

  bool biometricEnabled = false;

  bool deviceSupportsBiometric = false;

  @override
  void initState() {
    super.initState();

    _loadSettings();

    _checkBiometricSupport();
  }

  Future<void> _loadSettings() async {
    setState(() {
      biometricEnabled = _storage.read<bool>('biometric_enabled') ?? false;
    });
  }

  Future<void> _checkBiometricSupport() async {
    try {
      final supported = await _auth.isDeviceSupported();

      final available = await _auth.canCheckBiometrics;

      setState(() {
        deviceSupportsBiometric = supported && available;
      });
    } catch (_) {}
  }

  Future<void> _toggleBiometric(bool value) async {
    try {
      final supported = await _auth.isDeviceSupported();

      final available = await _auth.canCheckBiometrics;

      if (!supported || !available) {
        _showMessage(
          'Fingerprint authentication is not available on this device',
          isError: true,
        );

        return;
      }

      final authenticated = await _auth.authenticate(
        localizedReason: 'Authenticate to enable fingerprint security',

        options: const AuthenticationOptions(
          biometricOnly: true,
          stickyAuth: true,
        ),
      );

      if (!authenticated) {
        _showMessage('Authentication cancelled', isError: true);

        return;
      }

      await _storage.write('biometric_enabled', value);

      setState(() {
        biometricEnabled = value;
      });

      _showMessage(
        value
            ? 'Fingerprint security enabled'
            : 'Fingerprint security disabled',
      );
    } catch (e) {
      _showMessage(e.toString(), isError: true);
    }
  }

  Future<void> _testFingerprint() async {
    try {
      final authenticated = await _auth.authenticate(
        localizedReason: 'Authenticate using fingerprint',

        options: const AuthenticationOptions(
          biometricOnly: true,
          stickyAuth: true,
        ),
      );

      if (authenticated) {
        _showMessage('Fingerprint verified successfully');
      } else {
        _showMessage('Fingerprint verification failed', isError: true);
      }
    } catch (e) {
      _showMessage(e.toString(), isError: true);
    }
  }

  void _showMessage(String message, {bool isError = false}) {
    context.showSnackbar(
      message: message.split('Exception:').last,

      backgroundColor: isError ? AppColors.danger : AppColors.success,
    );
  }

  Widget _tile({
    required IconData icon,
    required String title,
    required String subtitle,
    required Widget trailing,
    VoidCallback? onTap,
    Color? iconColor,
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
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),

        child: Row(
          children: [
            Container(
              width: 54,
              height: 54,

              decoration: BoxDecoration(
                color: (iconColor ?? AppColors.primary).withOpacity(.10),

                borderRadius: BorderRadius.circular(18),
              ),

              child: Icon(icon, color: iconColor ?? AppColors.primary),
            ),

            const SizedBox(width: 16),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    title,

                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    subtitle,

                    style: const TextStyle(
                      fontSize: 13,
                      height: 1.5,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),

            trailing,
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 30),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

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
                          "Security",
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w800,
                            color: AppColors.textPrimary,
                          ),
                        ),

                        SizedBox(height: 4),

                        Text(
                          "Manage your vault protection",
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

              const SizedBox(height: 28),

              /// SECURITY HERO CARD
              Container(
                width: double.infinity,

                padding: const EdgeInsets.all(24),

                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.primary,
                      AppColors.primary.withOpacity(.8),
                    ],

                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),

                  borderRadius: BorderRadius.circular(30),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Container(
                      width: 62,
                      height: 62,

                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(.15),

                        borderRadius: BorderRadius.circular(20),
                      ),

                      child: const Icon(
                        Icons.shield_rounded,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),

                    const SizedBox(height: 22),

                    const Text(
                      "Security Center",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      biometricEnabled
                          ? "Biometric protection is currently active on your device."
                          : "Enable fingerprint authentication for additional vault protection.",

                      style: TextStyle(
                        fontSize: 14,
                        height: 1.6,
                        color: Colors.white.withOpacity(.9),
                      ),
                    ),

                    const SizedBox(height: 24),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),

                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(.12),

                        borderRadius: BorderRadius.circular(100),
                      ),

                      child: Row(
                        mainAxisSize: MainAxisSize.min,

                        children: [
                          Icon(
                            biometricEnabled
                                ? Icons.check_circle
                                : Icons.lock_outline,

                            size: 18,
                            color: Colors.white,
                          ),

                          const SizedBox(width: 8),

                          Text(
                            biometricEnabled
                                ? "Protection Enabled"
                                : "Protection Disabled",

                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              /// SECTION TITLE
              const Text(
                "Authentication",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),

              const SizedBox(height: 16),

              /// BIOMETRIC CARD
              Container(
                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: AppColors.white,

                  borderRadius: BorderRadius.circular(28),

                  border: Border.all(color: AppColors.border),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(.03),

                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),

                child: Row(
                  children: [
                    Container(
                      width: 58,
                      height: 58,

                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(.10),

                        borderRadius: BorderRadius.circular(18),
                      ),

                      child: const Icon(
                        Icons.fingerprint_rounded,
                        color: AppColors.primary,
                        size: 28,
                      ),
                    ),

                    const SizedBox(width: 16),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          const Text(
                            "Fingerprint Authentication",

                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),

                          const SizedBox(height: 5),

                          Text(
                            biometricEnabled
                                ? "Enabled and protecting your vaults"
                                : "Disabled for this device",

                            style: const TextStyle(
                              fontSize: 13,
                              height: 1.5,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Switch(
                      value: biometricEnabled,

                      activeColor: AppColors.primary,

                      onChanged: _toggleBiometric,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 22),

              /// STATUS
              _tile(
                icon: Icons.verified_user_rounded,

                title: "Device Security Status",

                subtitle: deviceSupportsBiometric
                    ? "Your device supports secure biometric authentication."
                    : "Biometric authentication is unavailable.",

                iconColor: deviceSupportsBiometric
                    ? Colors.green
                    : Colors.orange,

                trailing: Icon(
                  deviceSupportsBiometric
                      ? Icons.check_circle_rounded
                      : Icons.error_outline_rounded,

                  color: deviceSupportsBiometric ? Colors.green : Colors.orange,
                ),
              ),

              _tile(
                icon: Icons.touch_app_rounded,

                title: "Test Fingerprint",

                subtitle: "Verify biometric authentication instantly.",

                onTap: _testFingerprint,

                trailing: Container(
                  width: 42,
                  height: 42,

                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(.08),

                    borderRadius: BorderRadius.circular(14),
                  ),

                  child: const Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 16,
                    color: AppColors.primary,
                  ),
                ),
              ),

              const SizedBox(height: 24),

              /// INFO BOX
              Container(
                width: double.infinity,

                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(.08),

                  borderRadius: BorderRadius.circular(24),
                ),

                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Container(
                      width: 42,
                      height: 42,

                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(.12),

                        borderRadius: BorderRadius.circular(14),
                      ),

                      child: const Icon(
                        Icons.info_outline_rounded,
                        color: AppColors.primary,
                      ),
                    ),

                    const SizedBox(width: 14),

                    const Expanded(
                      child: Text(
                        "Fingerprint authentication adds an extra layer of protection before accessing sensitive vault data.",

                        style: TextStyle(
                          height: 1.6,
                          fontSize: 13,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
