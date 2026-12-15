import 'package:drHeals/core/design_system/arc_spinner.dart';
import 'package:drHeals/core/design_system/brand_logo.dart';
import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/features/splash/presentation/view_model/app_config_cubit.dart';
import 'package:drHeals/features/splash/presentation/view_model/app_config_state.dart';
import 'package:drHeals/features/splash/presentation/widgets/splash_error.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// First screen. Stays until `AppController` redirects: the bar fills in [loadDuration],
/// then the slow-network message shows; a failed config load shows Retry.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  static const Duration loadDuration = Duration(seconds: 5);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  // `preserve` keeps the 5 s wait when the OS has animations turned off.
  late final AnimationController _progress = AnimationController(
    vsync: this,
    duration: SplashScreen.loadDuration,
    animationBehavior: AnimationBehavior.preserve,
  );

  @override
  void initState() {
    super.initState();
    _progress.forward();
  }

  @override
  void dispose() {
    _progress.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: context.plainSystemBars,
      child: Scaffold(
        backgroundColor: colors.surface,
        body: Stack(
          children: [
            Positioned(
              top: -60,
              right: -60,
              child: Container(
                width: 220,
                height: 220,
                decoration: BoxDecoration(color: colors.primaryContainer, shape: BoxShape.circle),
              ),
            ),
            Positioned(
              left: -40,
              bottom: 120,
              child: Container(
                width: 120,
                height: 48,
                decoration: BoxDecoration(color: colors.accent, borderRadius: AppRadius.pillAll),
              ),
            ),
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const BrandLogo(),
                  const SizedBox(height: 10),
                  Text(
                    'Meds in minutes, care you can trust.',
                    textAlign: TextAlign.center,
                    style: context.textStyles.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
                  ),
                ],
              ),
            ),
            BlocConsumer<AppConfigCubit, AppConfigState>(
              listenWhen: (previous, current) =>
                  previous.status == AppConfigStatus.failure && current.status == AppConfigStatus.loading,
              listener: (context, state) => _progress.forward(from: 0),
              builder: (context, state) {
                if (state.status == AppConfigStatus.failure) {
                  return Positioned(
                    left: AppSpacing.screenPadding,
                    right: AppSpacing.screenPadding,
                    bottom: AppSpacing.s10,
                    child: SplashError(onRetry: context.read<AppConfigCubit>().load),
                  );
                }
                return _SplashProgress(progress: _progress);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _SplashProgress extends StatelessWidget {
  const _SplashProgress({required this.progress});

  final AnimationController progress;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return AnimatedBuilder(
      animation: progress,
      builder: (context, _) {
        if (progress.isCompleted) {
          return Positioned(
            left: AppSpacing.s6,
            right: AppSpacing.s6,
            bottom: 64,
            child: Column(
              children: [
                const ArcSpinner(),
                const SizedBox(height: 10),
                Semantics(
                  liveRegion: true,
                  child: Text(
                    'Taking longer than usual…\nCheck your internet connection.',
                    textAlign: TextAlign.center,
                    style: context.textStyles.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
                  ),
                ),
              ],
            ),
          );
        }
        return Positioned(
          left: 0,
          right: 0,
          bottom: 72,
          child: Center(
            child: Container(
              width: 120,
              height: 4,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(color: colors.primaryContainer, borderRadius: BorderRadius.circular(2)),
              alignment: Alignment.centerLeft,
              child: FractionallySizedBox(
                widthFactor: progress.value,
                heightFactor: 1,
                child: ColoredBox(color: colors.primary),
              ),
            ),
          ),
        );
      },
    );
  }
}
