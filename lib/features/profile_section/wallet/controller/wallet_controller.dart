import 'package:get/get.dart';
import 'package:drHeals/core/api/call.api.dart';
import 'package:drHeals/core/api/url.api.dart';
import 'package:drHeals/core/const/enum.const.dart';
import 'package:drHeals/core/utils/logger.util.dart';
import 'package:drHeals/data/models/transaction.model.dart';
import 'package:drHeals/services/app_service.dart';

class WalletState {
  List<TransactionData> transactions;
  bool isLoading;
  int currentPage;
  int futurePage;
  double totalCredited;
  double totalDebited;
  WalletState({
    this.transactions = const [],
    this.isLoading = false,
    this.currentPage = 1,
    this.futurePage = 1,
    this.totalCredited = 0.0,
    this.totalDebited = 0.0,
  });
  WalletState copyWith({List<TransactionData>? transactions, bool? isLoading, int? currentPage, int? futurePage, double? totalCredited, double? totalDebited}) {
    return WalletState(
      transactions: transactions ?? this.transactions,
      isLoading: isLoading ?? this.isLoading,
      currentPage: currentPage ?? this.currentPage,
      futurePage: futurePage ?? this.futurePage,
      totalCredited: totalCredited ?? this.totalCredited,
      totalDebited: totalDebited ?? this.totalDebited,
    );
  }
}

class WalletController extends GetxController {
  final _state = WalletState().obs;
  WalletState get state => _state.value;
  set state(WalletState value) => _state.value = value;

  final int limit = 10;

  void onInitialize() {
    super.onInit();
    Get.find<AppController>().fetchUserProfile();
    fetchTransactions(reset: true);
  }

  Future<void> fetchTransactions({bool reset = false}) async {
    if (state.isLoading) return;
    if (reset) {
      state = state.copyWith(transactions: [], currentPage: 1, futurePage: 1, totalCredited: 0, totalDebited: 0);
    }
    state = state.copyWith(isLoading: true);
    try {
      final resp = await ApiCall.get("${UrlApi.walletTransactions}?page=${state.currentPage}&limit=$limit");
      TransactionModel transactionModel = TransactionModel.fromJson(resp);
      if (transactionModel.status == ApiStatus.success.name) {
        final nextItems = transactionModel.data?.transactions ?? [];
        final nextFuturePage = nextItems.isNotEmpty ? state.futurePage + 1 : state.futurePage;

        // Calculate totals for new items
        double currentCredited = state.totalCredited;
        double currentDebited = state.totalDebited;
        for (var item in nextItems) {
          final amount = item.amount?.toDouble() ?? 0.0;
          if (item.txType?.toUpperCase() == "CREDIT") {
            currentCredited += amount;
          } else if (item.txType?.toUpperCase() == "DEBIT") {
            currentDebited += amount;
          }
        }

        state = state.copyWith(
          transactions: [...state.transactions, ...nextItems],
          futurePage: nextFuturePage,
          totalCredited: currentCredited,
          totalDebited: currentDebited,
        );
      }
    } catch (e) {
      LoggerUtil.instance.logError('Failed to fetch transactions: $e');
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  void onScrollEnd() {
    if (state.futurePage > state.currentPage && !state.isLoading) {
      state = state.copyWith(currentPage: state.futurePage);
      fetchTransactions();
    }
  }
}
