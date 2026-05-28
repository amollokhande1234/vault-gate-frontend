part of 'vault_cubit.dart';

abstract class VaultState extends Equatable {
  const VaultState();

  @override
  List<Object?> get props => [];
}

class VaultInitial extends VaultState {
  const VaultInitial();
}

class VaultLoading extends VaultState {
  const VaultLoading();
}

class VaultsLoaded extends VaultState {
  final List<VaultModel> vaults;

  const VaultsLoaded(this.vaults);

  @override
  List<Object?> get props => [vaults];
}

class VaultLoaded extends VaultState {
  final VaultModel vault;

  const VaultLoaded(this.vault);

  @override
  List<Object?> get props => [vault];
}

class VaultCreated extends VaultState {
  final VaultModel vault;
  final String message;

  const VaultCreated(this.vault, this.message);

  @override
  List<Object?> get props => [vault, message];
}

class VaultUpdated extends VaultState {
  final VaultModel vault;
  final String message;

  const VaultUpdated(this.vault, this.message);

  @override
  List<Object?> get props => [vault, message];
}

class VaultDeleted extends VaultState {
  final String message;

  const VaultDeleted(this.message);

  @override
  List<Object?> get props => [message];
}

class VaultUnlocked extends VaultState {
  final VaultModel vault;
  final String message;

  const VaultUnlocked(this.vault, this.message);

  @override
  List<Object?> get props => [vault, message];
}

class VaultFailure extends VaultState {
  final String error;

  const VaultFailure(this.error);

  @override
  List<Object?> get props => [error];
}

///// UNLOCKED STate
abstract class VaultUnlockState {}

class VaultUnlockInitial extends VaultUnlockState {}

class VaultUnlockLoading extends VaultUnlockState {}

class VaultUnlockSuccess extends VaultUnlockState {
  final VaultModel vault;
  final String message;

  VaultUnlockSuccess({required this.vault, required this.message});
}

class VaultUnlockFailure extends VaultUnlockState {
  final String error;

  VaultUnlockFailure(this.error);
}
