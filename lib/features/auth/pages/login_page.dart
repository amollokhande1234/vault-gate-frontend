// import 'package:flutter/material.dart';
// import 'package:flutter/rendering.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:vault_guard/core/constants/app_colors.dart';
// import 'package:vault_guard/core/widgets/app_snakbar.dart';
// import '../../../../core/widgets/app_button.dart';
// import '../../../core/widgets/app_text_feild.dart';
// import '../../../main_exports.dart';
// import '../cubit/auth_cubit.dart';
// import '../cubit/auth_state.dart';

// class LoginPage extends StatefulWidget {
//   const LoginPage({super.key});

//   @override
//   State<LoginPage> createState() => _LoginPageState();
// }

// class _LoginPageState extends State<LoginPage> {
//   final _formKey = GlobalKey<FormState>();

//   final emailController = TextEditingController();
//   final passwordController = TextEditingController();

//   bool obscurePassword = true;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xffF8F9FA),
//       body: SafeArea(
//         child: Center(
//           child: SingleChildScrollView(
//             padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
//             child: ConstrainedBox(
//               constraints: const BoxConstraints(maxWidth: 450),
//               child: Form(
//                 key: _formKey,
//                 child: Column(
//                   children: [
//                     Container(
//                       height: 80,
//                       width: 80,
//                       decoration: BoxDecoration(
//                         color: const Color(0xff111827),
//                         borderRadius: BorderRadius.circular(20),
//                       ),
//                       child: const Icon(
//                         Icons.security,
//                         color: Colors.white,
//                         size: 40,
//                       ),
//                     ),

//                     const SizedBox(height: 24),

//                     const Text(
//                       'Vault Guard',
//                       style: TextStyle(
//                         fontSize: 28,
//                         fontWeight: FontWeight.w700,
//                         color: Color(0xff111827),
//                       ),
//                     ),

//                     const SizedBox(height: 8),

//                     const Text(
//                       'Sign in to access the security dashboard',
//                       textAlign: TextAlign.center,
//                       style: TextStyle(color: Color(0xff6B7280), fontSize: 14),
//                     ),

//                     const SizedBox(height: 40),

//                     AppTextField(
//                       controller: emailController,
//                       hintText: 'Email Address',
//                       keyboardType: TextInputType.emailAddress,
//                       prefixIcon: const Icon(Icons.mail_outline),
//                     ),

//                     const SizedBox(height: 16),

//                     AppTextField(
//                       controller: passwordController,
//                       hintText: 'Password',
//                       obscureText: obscurePassword,
//                       prefixIcon: const Icon(Icons.lock_outline),
//                       suffixIcon: IconButton(
//                         onPressed: () {
//                           setState(() {
//                             obscurePassword = !obscurePassword;
//                           });
//                         },
//                         icon: Icon(
//                           obscurePassword
//                               ? Icons.visibility_off_outlined
//                               : Icons.visibility_outlined,
//                         ),
//                       ),
//                     ),

//                     const SizedBox(height: 12),

//                     Align(
//                       alignment: Alignment.centerRight,
//                       child: TextButton(
//                         onPressed: () {},
//                         child: const Text(
//                           'Forgot Password?',
//                           style: TextStyle(color: Color(0xff111827)),
//                         ),
//                       ),
//                     ),

//                     const SizedBox(height: 16),

//                     BlocConsumer<AuthCubit, AuthState>(
//                       listener: (context, state) {
//                         if (state is AuthSuccess) {
//                           context.showSnackbar(
//                             message: state.message,
//                             backgroundColor: AppColors.success,
//                           );

//                           context.go('/home');
//                         }

//                         if (state is AuthFailure) {
//                           context.showSnackbar(
//                             message: state.error,
//                             backgroundColor: AppColors.danger,
//                           );
//                         }
//                       },
//                       builder: (context, state) {
//                         return AppButton(
//                           title: 'Login',
//                           isLoading: state is AuthLoading,
//                           onPressed: () {

//                             if(emailController.text.trim().isEmpty || passwordController.text.trim().isEmpty) {

//                               context.showSnackbar(message: 'All Feilds Required',backgroundColor: AppColors.danger);
//                               return ;

//                             }

//                             context.read<AuthCubit>().login(
//                               email: emailController.text.trim(),
//                               password: passwordController.text.trim(),
//                             );
//                           },
//                         );
//                       },
//                     ),

//                     const SizedBox(height: 32),

//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         const Text(
//                           "Don't have an account?",
//                           style: TextStyle(color: Color(0xff6B7280)),
//                         ),
//                         TextButton(
//                           onPressed: () {
//                             context.push('/register');
//                           },
//                           child: const Text(
//                             'Register',
//                             style: TextStyle(
//                               fontWeight: FontWeight.w600,
//                               color: Color(0xff111827),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_snakbar.dart';
import '../../../core/widgets/app_text_feild.dart';
import '../../../main_exports.dart';
import '../cubit/auth_cubit.dart';
import '../cubit/auth_state.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 30),

          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 450),

              child: Form(
                key: _formKey,

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    /// LOGO
                    Center(
                      child: Container(
                        height: 90,
                        width: 90,

                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(28),

                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primary.withOpacity(.25),
                              blurRadius: 24,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),

                        child: const Icon(
                          Icons.lock_outline_rounded,
                          color: Colors.white,
                          size: 42,
                        ),
                      ),
                    ),

                    const SizedBox(height: 28),

                    /// TITLE
                    const Center(
                      child: Column(
                        children: [
                          Text(
                            "Welcome Back",
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textPrimary,
                            ),
                          ),

                          SizedBox(height: 8),

                          Text(
                            "Login to continue securely",
                            style: TextStyle(
                              fontSize: 14,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 36),

                    /// EMAIL
                    _sectionCard(
                      title: "Email Address",

                      child: AppTextField(
                        controller: emailController,
                        hintText: 'Enter your email',
                        keyboardType: TextInputType.emailAddress,
                        prefixIcon: const Icon(Icons.mail_outline_rounded),

                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "Email is required";
                          }

                          return null;
                        },
                      ),
                    ),

                    const SizedBox(height: 18),

                    /// PASSWORD
                    _sectionCard(
                      title: "Password",

                      child: AppTextField(
                        controller: passwordController,
                        hintText: 'Enter your password',
                        obscureText: obscurePassword,
                        prefixIcon: const Icon(Icons.lock_outline_rounded),

                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              obscurePassword = !obscurePassword;
                            });
                          },

                          icon: Icon(
                            obscurePassword
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                          ),
                        ),

                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "Password is required";
                          }

                          return null;
                        },
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Align(
                    //   alignment: Alignment.centerRight,

                    //   child: TextButton(
                    //     onPressed: () {},

                    //     child: const Text(
                    //       "Forgot Password?",
                    //       style: TextStyle(
                    //         fontWeight: FontWeight.w600,
                    //         color: AppColors.textPrimary,
                    //       ),
                    //     ),
                    //   ),
                    // ),

                    // const SizedBox(height: 14),

                    /// LOGIN BUTTON
                    BlocConsumer<AuthCubit, AuthState>(
                      listener: (context, state) {
                        if (state is AuthSuccess) {
                          context.showSnackbar(
                            message: state.message,
                            backgroundColor: AppColors.success,
                          );

                          context.go('/home');
                        }

                        if (state is AuthFailure) {
                          context.showSnackbar(
                            message: state.error,
                            backgroundColor: AppColors.danger,
                          );
                        }
                      },

                      builder: (context, state) {
                        return AppButton(
                          title: "Login",
                          isLoading: state is AuthLoading,

                          onPressed: () {
                            if (!_formKey.currentState!.validate()) {
                              return;
                            }

                            context.read<AuthCubit>().login(
                              email: emailController.text.trim(),
                              password: passwordController.text.trim(),
                            );
                          },
                        );
                      },
                    ),

                    const SizedBox(height: 30),

                    /// FOOTER
                    Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,

                        children: [
                          const Text(
                            "Don't have an account?",
                            style: TextStyle(color: AppColors.textSecondary),
                          ),

                          TextButton(
                            onPressed: () {
                              context.push('/register');
                            },

                            child: const Text(
                              "Register",
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: AppColors.textPrimary,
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
          ),
        ),
      ),
    );
  }

  Widget _sectionCard({required String title, required Widget child}) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),

        border: Border.all(color: AppColors.border),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.03),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),

          const SizedBox(height: 14),

          child,
        ],
      ),
    );
  }
}
