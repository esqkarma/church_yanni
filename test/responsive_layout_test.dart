import 'package:church_user/features/authentication/presentation/pages/widgets/auth_illustration.dart';
import 'package:church_user/shared/widgets/responsive_card_grid.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Widget _testApp(Widget child, {double textScale = 1}) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    minTextAdapt: true,
    splitScreenMode: true,
    builder: (context, _) => MaterialApp(
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context)
            .copyWith(textScaler: TextScaler.linear(textScale)),
        child: child!,
      ),
      home: Scaffold(body: SingleChildScrollView(child: child)),
    ),
  );
}

void main() {
  testWidgets('Cards use two columns when there is space', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(420, 640);
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      _testApp(
        const ResponsiveCardGrid(
          children: [Text('First card'), Text('Second card')],
        ),
      ),
    );

    final first = tester.getTopLeft(find.text('First card'));
    final second = tester.getTopLeft(find.text('Second card'));
    expect(second.dy, first.dy);
    expect(second.dx, greaterThan(first.dx));
    expect(tester.takeException(), isNull);
  });

  testWidgets('Long text can wrap and cards stack in a narrow viewport', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(280, 480);
    addTearDown(tester.view.reset);

    const first = 'A long service description that wraps onto several lines';
    const second = 'Second card';
    await tester.pumpWidget(
      _testApp(
        const ResponsiveCardGrid(children: [Text(first), Text(second)]),
        textScale: 2,
      ),
    );

    expect(
      tester.getTopLeft(find.text(second)).dy,
      greaterThanOrEqualTo(tester.getBottomLeft(find.text(first)).dy),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('Authentication artwork fits a narrow viewport', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(280, 480);
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      _testApp(
        const Column(
          children: [
            AuthIllustration(AuthIllustration.login),
            AuthIllustration(AuthIllustration.family),
            AuthIllustration(AuthIllustration.house),
          ],
        ),
      ),
    );

    expect(find.byType(Image), findsNWidgets(3));
    for (var index = 0; index < 3; index++) {
      final size = tester.getSize(find.byType(Image).at(index));
      expect(size.width, lessThanOrEqualTo(280));
      expect(size.height, lessThan(140));
    }

    final assets = await tester.runAsync(
      () => AssetManifest.loadFromAssetBundle(rootBundle),
    );
    expect(
      assets!.listAssets(),
      containsAll([
        AuthIllustration.login,
        AuthIllustration.family,
        AuthIllustration.house,
      ]),
    );
    expect(tester.takeException(), isNull);
  });
}
