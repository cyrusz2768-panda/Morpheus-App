import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:morpheus/features/privacy/presentation/privacy_page.dart';
import 'package:morpheus/l10n/app_text.dart';

void main() {
  testWidgets('隐私说明覆盖当前存储、加密、备份、权限与外部分享边界', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 480);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(
      MaterialApp(
        locale: morpheusLocale,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.linear(2),
          ),
          child: child!,
        ),
        home: const PrivacyPage(),
      ),
    );

    expect(find.text('隐私与数据'), findsOneWidget);
    expect(find.textContaining('没有加密'), findsOneWidget);
    expect(find.textContaining('系统可能'), findsOneWidget);
    expect(find.textContaining('不提供云同步或备份恢复'), findsOneWidget);
    expect(find.textContaining('系统分享面板'), findsWidgets);
    final cleanup = find.textContaining('超过一天的旧文件');
    expect(cleanup.hitTestable(), findsNothing);
    await tester.scrollUntilVisible(cleanup, 220, maxScrolls: 35);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
