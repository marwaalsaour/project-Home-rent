<<<<<<< HEAD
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
=======
abstract class WalletState {}

class WalletInitial extends WalletState {
  final double balance;
  WalletInitial(this.balance);
}

class WalletUpdated extends WalletState {
  final double balance;
  WalletUpdated(this.balance);
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
}

class WalletError extends WalletState {
  final String message;
<<<<<<< HEAD

  const WalletError(this.message);

  @override
  List<Object?> get props => [message];
=======
  WalletError(this.message);
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
}
