import 'package:flutter_bloc/flutter_bloc.dart';
import 'wallet_state.dart';
<<<<<<< HEAD
import '../../../core/api/api_service.dart';

class WalletCubit extends Cubit<WalletState> {
  final ApiService api;
  double balance = 0.0;

  WalletCubit(this.api) : super(WalletLoading());

  /// تحميل رصيد المستخدم من السيرفر
  Future<void> loadWallet() async {
    emit(WalletLoading());
    try {
      final data = await api.getWalletBalance();
      balance = (data['balance'] is num)
          ? (data['balance'] as num).toDouble()
          : double.tryParse(data['balance'].toString()) ?? 0.0;
      emit(WalletUpdated(balance));
    } catch (e) {
      emit(WalletError("فشل تحميل رصيد المحفظة: $e"));
    }
  }

  /// إضافة مبلغ (من السيرفر)
  Future<void> addFunds(double amount) async {
    emit(WalletLoading());
    try {
      final data = await api.addFunds(amount);
      balance = (data['balance'] is num)
          ? (data['balance'] as num).toDouble()
          : double.tryParse(data['balance'].toString()) ?? 0.0;
      emit(WalletUpdated(balance));
    } catch (e) {
      emit(WalletError("فشل إضافة الأموال: $e"));
    }
  }

  /// خصم مبلغ محلي فقط بعد نجاح الحجز
  void subtractBalance(double amount) {
    balance -= amount;
    if (balance < 0) balance = 0;
    emit(WalletUpdated(balance));
  }
=======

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
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
}
