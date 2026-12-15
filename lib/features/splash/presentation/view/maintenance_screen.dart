import 'package:drHeals/core/helper/snackbar_helper.dart';
import 'package:drHeals/features/splash/presentation/view_model/app_config_cubit.dart';
import 'package:drHeals/features/splash/presentation/widgets/open_external.dart';
import 'package:drHeals/features/splash/presentation/widgets/status_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Shown while the server reports maintenance. [AppConfigCubit] re-checks every 60 s.
class MaintenanceScreen extends StatelessWidget {
  const MaintenanceScreen({super.key});

  Future<void> _callSupport(BuildContext context) async {
    final phone = context.read<AppConfigCubit>().state.config?.support?.call?.trim() ?? '';
    final opened = phone.isNotEmpty && await openExternal(Uri(scheme: 'tel', path: phone));
    if (!opened) SnackBarHelper.error('Could not open the phone app');
  }

  @override
  Widget build(BuildContext context) {
    return StatusPage(
      icon: Symbols.construction_rounded,
      title: 'We’re upgrading Clarivance One',
      message: 'We’ll be back shortly. Your cart and orders are safe. For urgent help, call us.',
      actionIcon: Symbols.call_rounded,
      actionLabel: 'Call support',
      onAction: () => _callSupport(context),
      footnote: 'Retrying automatically every 60 s',
    );
  }
}
