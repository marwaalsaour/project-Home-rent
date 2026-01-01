import 'package:flutter_bloc/flutter_bloc.dart';
import 'wallet_state.dart';

class WalletCubit extends Cubit<WalletState> {
  double balance = 500.0; // رصيد افتراضي للتجربة

  WalletCubit() : super(WalletUpdated(500.0));

  void addFunds(double amount) {
    balance += amount;
    emit(WalletUpdated(balance));
  }

  void subtractBalance(double amount) {
    balance -= amount;
    emit(WalletUpdated(balance));
  }

  double get currentBalance => balance;
}
