import 'package:drHeals/core/const/app.const.dart';
import 'package:drHeals/core/helper/snackbar_helper.dart';
import 'package:drHeals/data/models/appSetting.model.dart';
import 'package:drHeals/features/splash/presentation/view_model/app_config_cubit.dart';
import 'package:drHeals/features/splash/presentation/widgets/open_external.dart';
import 'package:drHeals/features/splash/presentation/widgets/status_page.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Blocks the app until the user installs the required version.
class ForceUpdateScreen extends StatelessWidget {
  const ForceUpdateScreen({super.key});

  static Uri? _storeUri(Config? config) {
    final candidates = defaultTargetPlatform == TargetPlatform.iOS
        ? [config?.appStoreUrl]
        : [config?.playStoreUrl, config?.apkDownloadUrl];
    for (final url in candidates) {
      final uri = Uri.tryParse(url?.trim() ?? '');
      if (uri != null && uri.hasScheme) return uri;
    }
    return null;
  }

  Future<void> _openStore(Config? config) async {
    final uri = _storeUri(config);
    final opened = uri != null && await openExternal(uri);
    if (!opened) SnackBarHelper.error('Could not open the store');
  }

  @override
  Widget build(BuildContext context) {
    final config = context.select((AppConfigCubit cubit) => cubit.state.config);
    final latest = config?.appVersion?.trim() ?? '';
    return StatusPage(
      icon: Symbols.system_update_rounded,
      title: 'Update required',
      message: 'A new version of Clarivance One is available with important fixes. Please update to continue.',
      actionIcon: Symbols.open_in_new_rounded,
      actionLabel: 'Update now',
      onAction: () => _openStore(config),
      footnote: ['You have v${AppConst.appVersion}', if (latest.isNotEmpty) 'Latest v$latest'].join(' · '),
    );
  }
}
