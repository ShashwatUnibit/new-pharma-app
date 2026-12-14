/// Load state shared by every screen's ViewModel state.
enum ViewStatus {
  initial,
  loading,
  success,
  empty,
  failure;

  bool get isLoading => this == ViewStatus.loading;
  bool get isSuccess => this == ViewStatus.success;
  bool get isEmpty => this == ViewStatus.empty;
  bool get isFailure => this == ViewStatus.failure;
}
