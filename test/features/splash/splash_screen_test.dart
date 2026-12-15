import 'dart:async';

import 'package:drHeals/core/network/app_failure.dart';
import 'package:drHeals/core/network/result.dart';
import 'package:drHeals/core/theme/app_theme.dart';
import 'package:drHeals/data/models/appSetting.model.dart';
import 'package:drHeals/features/splash/data/app_config_repository.dart';
import 'package:drHeals/features/splash/presentation/view/splash_screen.dart';
import 'package:drHeals/features/splash/presentation/view_model/app_config_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements AppConfigRepository {}

void main() {
  testWidgets('bar for 5 s, then slow message, then error with a working Retry', (tester) async {
    final repository = _MockRepository();
    final pending = Completer<Result<Config>>();
    when(repository.fetchConfig).thenAnswer((_) => pending.future);
    final cubit = AppConfigCubit(repository);
    addTearDown(cubit.close);
    unawaited(cubit.load());

    await tester.pumpWidget(
      BlocProvider.value(
        value: cubit,
        child: MaterialApp(theme: AppTheme.lightTheme, home: const SplashScreen()),
      ),
    );
    final bar = find.byType(FractionallySizedBox);
    final slow = find.textContaining('Taking longer than usual');

    await tester.pump(const Duration(milliseconds: 2500));
    expect(tester.widget<FractionallySizedBox>(bar).widthFactor, closeTo(0.5, 0.01));
    expect(slow, findsNothing);

    await tester.pump(const Duration(milliseconds: 2510));
    expect(bar, findsNothing);
    expect(slow, findsOneWidget);

    pending.complete(const Failure(NetworkFailure()));
    await tester.pump();
    await tester.pump();
    expect(find.text('We couldn’t start Clarivance One'), findsOneWidget);

    when(repository.fetchConfig).thenAnswer((_) => Completer<Result<Config>>().future);
    await tester.tap(find.text('Retry'));
    await tester.pump();
    await tester.pump();
    expect(find.text('Retry'), findsNothing);
    expect(tester.widget<FractionallySizedBox>(bar).widthFactor, lessThan(0.1));
  });
}
