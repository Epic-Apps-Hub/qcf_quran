// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qcf_quran/qcf_quran.dart';

void main() {
  test('convertToArabicNumber converts western digits to Arabic-Indic', () {
    expect(convertToArabicNumber('123'), '١٢٣');
  });

  test('QcfController manages navigation, theme, and verse highlight', () {
    final ctrl = QcfController(initialPage: 1);
    addTearDown(ctrl.dispose);

    expect(ctrl.currentPage, equals(1));
    ctrl.jumpToVerse(2, 255, highlight: true);
    expect(ctrl.currentPage, equals(42));
    expect(ctrl.selectedVerse, equals((2, 255)));

    final highlighted = ctrl.themeWithSelectionHighlight();
    expect(highlighted.verseBackgroundColor?.call(2, 255), isNotNull);
    expect(highlighted.verseBackgroundColor?.call(1, 1), isNull);

    ctrl.setTheme(QcfThemeData.fromBrightness(Brightness.dark));
    expect(ctrl.theme.pageBackgroundColor.computeLuminance(), lessThan(0.2));

    ctrl.jumpToSurah(114);
    expect(ctrl.currentPage, equals(604));
    expect(() => ctrl.jumpToPage(0), throwsRangeError);
  });

  testWidgets('QcfPage and PageviewQuran support toggleable autoFit mode', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: QcfPage(pageNumber: 1))),
    );
    expect(find.byType(FittedBox), findsNothing);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PageviewQuran(
            initialPageNumber: 1,
            autoFit: true,
            theme: QcfThemeData.dark(),
          ),
        ),
      ),
    );
    await tester.pump();
    expect(find.byType(FittedBox), findsWidgets);
    expect(find.byType(ColorFiltered), findsWidgets);
  });
}
