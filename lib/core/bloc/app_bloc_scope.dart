import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Provides the app-scoped Cubits (Auth, Cart, Address, Config, ...) above the router.
/// Slices add their providers to [_providers] with `BlocProvider.value(value: sl<XCubit>())`.
class AppBlocScope extends StatelessWidget {
  const AppBlocScope({super.key, required this.child});

  final Widget child;

  static List<BlocProvider> _providers() => [];

  @override
  Widget build(BuildContext context) {
    final providers = _providers();
    if (providers.isEmpty) return child;
    return MultiBlocProvider(providers: providers, child: child);
  }
}
