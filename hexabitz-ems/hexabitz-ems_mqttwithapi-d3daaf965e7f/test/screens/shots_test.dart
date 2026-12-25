// Renders the redesigned screens to PNG files with demo data:
//   flutter test test/screens --update-goldens
// Pictures land in test/screens/goldens/.
import 'package:ems/core/design/ems_nav.dart';
import 'package:ems/core/routes/routes.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/harness.dart';

Future<void> precacheImages(WidgetTester tester) async {
  await tester.runAsync(() async {
    for (final e in find.byType(Image).evaluate().toList()) {
      final w = e.widget as Image;
      await precacheImage(w.image, e);
    }
  });
}

Future<void> shoot(WidgetTester tester, String name) async {
  await precacheImages(tester);
  await settle(tester, const Duration(milliseconds: 600));
  await expectLater(find.byType(MaterialApp), matchesGoldenFile('goldens/$name.png'));
}

Future<void> openApp(WidgetTester tester, {Size size = const Size(1440, 900), Locale locale = const Locale('en', 'US')}) async {
  setSize(tester, size);
  await setUpSession(lang: locale.languageCode == 'ar' ? 'ar' : 'en');
  await pumpApp(tester, locale: locale);
  // Splash waits 5 s before it moves on.
  await settle(tester, const Duration(milliseconds: 6200));
  await settle(tester, const Duration(milliseconds: 2200));
}

Future<void> go(WidgetTester tester, String route) async {
  if (EmsNav.key.currentState == null) {
    debugPrint('NAV NULL; apps=${find.byType(MaterialApp).evaluate().length} '
        'texts=${find.byType(Text).evaluate().take(5).map((e) => (e.widget as Text).data).toList()}');
  }
  EmsNav.key.currentState!.pushReplacementNamed(route);
  await settle(tester, const Duration(milliseconds: 2400));
}

void main() {
  setUpAll(loadFonts);

  final routes = <String, String>{
    'dashboard': AppRoutes.DASHBOARD_PAGE,
    'city': AppRoutes.ZONING_CITY_ROUTE,
    'notifications': AppRoutes.Notifications_PAGE,
    'settings': AppRoutes.SETTINGS_PAGE,
    'consumption': AppRoutes.CONSUMPTIONS_PAGE,
    'analysis': AppRoutes.ANALYSIS_PAGE,
    'theme': AppRoutes.THEME_PAGE,
    'about': AppRoutes.ABOUT_PAGE,
    'meter': AppRoutes.METER_ROUTE,
    'users': AppRoutes.USERS_PAGE,
    'permissions': AppRoutes.PERMISSIONS_PAGE,
    'zoning_diagram': AppRoutes.ZONING_DIAGRAM_ROUTE,
    'history': AppRoutes.Reporting_HISTORY_PAGE,
    'current_report': AppRoutes.Current_Report_PAGE,
    'report_settings': AppRoutes.Reporting_SETTINGS_PAGE,
    'readings': AppRoutes.REAGINGS_ROUTE,
    'interface': AppRoutes.INTERFACE_ROUTE,
    'parameter': AppRoutes.PARAMETER_ROUTE,
  };

  for (final e in routes.entries) {
    testWidgets('desktop ${e.key}', (tester) async {
      await openApp(tester);
      if (e.value != AppRoutes.DASHBOARD_PAGE) await go(tester, e.value);
      await shoot(tester, 'desktop_${e.key}');
    });
  }

  testWidgets('analysis open section', (tester) async {
    await openApp(tester);
    await go(tester, AppRoutes.ANALYSIS_PAGE);
    await tester.tap(find.text('Two Dates consumption compare'));
    await settle(tester, const Duration(milliseconds: 1400));
    await shoot(tester, 'desktop_analysis_open');
  });

  testWidgets('permissions open role', (tester) async {
    await openApp(tester);
    await go(tester, AppRoutes.PERMISSIONS_PAGE);
    await tester.tap(find.text('Operator'));
    await settle(tester, const Duration(milliseconds: 900));
    await tester.tap(find.text('Meter:'));
    await settle(tester, const Duration(milliseconds: 900));
    await shoot(tester, 'desktop_permissions_open');
  });

  testWidgets('desktop dashboard arabic', (tester) async {
    await openApp(tester, locale: const Locale('ar', 'SA'));
    await shoot(tester, 'desktop_dashboard_ar');
  });

  testWidgets('mobile dashboard + drawer', (tester) async {
    await openApp(tester, size: const Size(390, 844));
    await shoot(tester, 'mobile_dashboard');
    await tester.tap(find.byIcon(Icons.menu_rounded));
    await settle(tester, const Duration(milliseconds: 1200));
    await shoot(tester, 'mobile_drawer');
  });

  testWidgets('sign in', (tester) async {
    setSize(tester, const Size(1440, 900));
    await setUpSession();
    await pumpApp(tester);
    await settle(tester, const Duration(milliseconds: 200));
    EmsNav.key.currentState!.pushReplacementNamed(AppRoutes.SIGN_IN_PAGE);
    await settle(tester, const Duration(milliseconds: 2500));
    await shoot(tester, 'desktop_sign_in');
    await settle(tester, const Duration(milliseconds: 6000));
  });

  testWidgets('city new row dialog + delete confirm', (tester) async {
    await openApp(tester);
    await go(tester, AppRoutes.ZONING_CITY_ROUTE);
    await tester.tap(find.byIcon(Icons.add_rounded).first);
    await settle(tester, const Duration(milliseconds: 1000));
    await shoot(tester, 'desktop_city_new');
    Navigator.of(tester.element(find.byType(TextFormField).first)).pop();
    await settle(tester, const Duration(milliseconds: 800));
    await tester.tap(find.byIcon(Icons.delete_outline_rounded).first);
    await settle(tester, const Duration(milliseconds: 1000));
    await shoot(tester, 'desktop_city_delete');
  });
}
