import 'package:drHeals/core/di/injector.dart';
import 'package:drHeals/features/splash/presentation/view_model/app_config_cubit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Provides the app-scoped Cubits (Auth, Cart, Address, Config, ...) above the router.
/// Slices add their providers to [_providers] with `BlocProvider.value(value: sl<XCubit>())`.
class AppBlocScope extends StatelessWidget {
  const AppBlocScope({super.key, required this.child});

  final Widget child;

  static List<BlocProvider> _providers() => [BlocProvider<AppConfigCubit>.value(value: sl<AppConfigCubit>())];

  @override
  Widget build(BuildContext context) {
    final providers = _providers();
    if (providers.isEmpty) return child;
    return MultiBlocProvider(providers: providers, child: child);
  }
}
