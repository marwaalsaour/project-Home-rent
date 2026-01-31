import 'package:equatable/equatable.dart';

abstract class WalletState extends Equatable {
  const WalletState();

  @override
  List<Object?> get props => [];
}

class WalletLoading extends WalletState {}

class WalletUpdated extends WalletState {
  final double balance;

  const WalletUpdated(this.balance);

  @override
  List<Object?> get props => [balance];
}

class WalletError extends WalletState {
  final String message;

  const WalletError(this.message);

  @override
  List<Object?> get props => [message];
}
