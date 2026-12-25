// Small checks for the shared design pieces the redesign is built on.
import 'package:ems/core/design/ems_dialog.dart';
import 'package:ems/core/design/ems_motion.dart';
import 'package:ems/core/design/ems_page_route.dart';
import 'package:ems/core/design/ems_theme.dart';
import 'package:ems/core/shared_widgets/simple_expandable_panel.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Widget _host(Widget child) => MaterialApp(
      theme: EmsTheme.light(),
      home: Scaffold(body: child),
    );

void main() {
  testWidgets('confirm dialog answers true on confirm and false on cancel',
      (tester) async {
    bool? answer;
    await tester.pumpWidget(_host(Builder(
      builder: (context) => TextButton(
        onPressed: () async {
          answer = await EmsDialog.confirm(context,
              title: 'Delete city',
              message: 'Are you sure?',
              confirmLabel: 'Delete',
              cancelLabel: 'Cancel');
        },
        child: const Text('open'),
      ),
    )));

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.text('Are you sure?'), findsOneWidget);
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(answer, isTrue);

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(answer, isFalse);
  });

  testWidgets('expandable panel opens and closes its content', (tester) async {
    await tester.pumpWidget(_host(const SimpleExpandablePanel(
      title: 'Two dates compare',
      expanded: SizedBox(height: 120, child: Text('inside')),
    )));
    expect(find.text('inside'), findsNothing);

    await tester.tap(find.text('Two dates compare'));
    await tester.pumpAndSettle();
    expect(find.text('inside'), findsOneWidget);

    await tester.tap(find.text('Two dates compare'));
    await tester.pumpAndSettle();
    expect(find.text('inside'), findsNothing);
  });

  testWidgets('page route uses the EMS timing', (tester) async {
    final route = EmsPageRoute<void>(builder: (_) => const SizedBox());
    expect(route.transitionDuration, EmsMotion.page);
    expect(route.reverseTransitionDuration.inMilliseconds, lessThan(500));
  });

  testWidgets('entrance ends fully visible in place', (tester) async {
    await tester.pumpWidget(_host(const EmsEntrance(
      index: 2,
      child: Text('card'),
    )));
    await tester.pumpAndSettle();
    final opacity = tester.widget<Opacity>(find
        .ancestor(of: find.text('card'), matching: find.byType(Opacity))
        .first);
    expect(opacity.opacity, 1);
  });
}
