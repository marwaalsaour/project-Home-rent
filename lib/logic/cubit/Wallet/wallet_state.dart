abstract class WalletState {}

class WalletInitial extends WalletState {
  final double balance;
  WalletInitial(this.balance);
}

class WalletUpdated extends WalletState {
  final double balance;
  WalletUpdated(this.balance);
}

class WalletError extends WalletState {
  final String message;
  WalletError(this.message);
}
