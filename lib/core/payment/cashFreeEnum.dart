enum CashFreeOrderState {
  active("ACTIVE"),
  paid("PAID"),
  expired("EXPIRED"),
  terminated("TERMINATED"),
  terminatedRequested("TERMINATED_REQUESTED");

  final String value;
  const CashFreeOrderState(this.value);

  static CashFreeOrderState fromString(String status) {
    return CashFreeOrderState.values.firstWhere((e) => e.value == status.toUpperCase(), orElse: () => CashFreeOrderState.expired);
  }
}