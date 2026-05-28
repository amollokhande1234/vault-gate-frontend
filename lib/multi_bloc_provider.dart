import 'package:dio/src/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vault_guard/features/dashboard/cubit/notication/notification_cubit.dart';
import 'package:vault_guard/features/dashboard/cubit/notication/notification_repo.dart';
import 'package:vault_guard/features/dashboard/cubit/otp_cubit.dart/otp_cubit.dart';
import 'package:vault_guard/features/dashboard/cubit/otp_cubit.dart/otp_repo.dart';
import 'package:vault_guard/features/dashboard/cubit/notication/profile_cubit.dart/profile_cubit.dart'
    show ProfileCubit;
import 'package:vault_guard/features/dashboard/cubit/valut_cubit/vault_unlock_cubit.dart';

import 'core/network/api_client.dart';
import 'core/secure_storage.dart/local_storage.dart';
import 'features/auth/cubit/auth_cubit.dart';
import 'features/auth/cubit/auth_repo.dart';
import 'features/dashboard/cubit/notication/profile_cubit.dart/profile_repo.dart';
import 'features/dashboard/cubit/user_cubit/user_cubit.dart';
import 'features/dashboard/cubit/user_cubit/user_repo.dart';
import 'features/dashboard/cubit/valut_cubit/vault_cubit.dart';
import 'features/dashboard/cubit/valut_cubit/vault_repo.dart';

class AppBlocProvider extends StatefulWidget {
  final Widget child;
  const AppBlocProvider({super.key, required this.child});

  @override
  State<AppBlocProvider> createState() => _AppBlocProviderState();
}

class _AppBlocProviderState extends State<AppBlocProvider> {
  late AuthCubit _authCubit;

  @override
  void initState() {
    super.initState();
    _authCubit = AuthCubit(AuthRepository(apiClient: API()));
    _initializeToken();
  }

  Future<void> _initializeToken() async {
    await _authCubit.initToken();
  }

  @override
  void dispose() {
    _authCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>.value(value: _authCubit),
        BlocProvider<VaultCubit>(
          create: (_) => VaultCubit(VaultRepository(apiClient: API())),
        ),

        BlocProvider<UserCubit>(
          create: (_) =>
              UserCubit(repository: UserRepository(apiClient: API())),
        ),

        BlocProvider(create: (_) => ProfileCubit(ProfileRepository(API()))),
        BlocProvider(create: (_) => OtpCubit(OtpRepository(API()))),
        BlocProvider(
          create: (_) =>
              UserCubit(repository: UserRepository(apiClient: API())),
        ),

        BlocProvider(
          create: (_) => VaultUnlockCubit(VaultRepository(apiClient: API())),
        ),

        BlocProvider(
          create: (_) => NotificationCubit(NotificationRepository(API())),
        ),

        BlocProvider(create: (_) => ProfileCubit(ProfileRepository(API()))),
      ],
      child: widget.child,
    );
  }
}
