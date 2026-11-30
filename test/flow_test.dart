import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:englishforarabic/core/data.dart';
import 'package:englishforarabic/core/logic.dart';
import 'package:englishforarabic/core/store.dart';
import 'package:englishforarabic/core/strings.dart';
import 'package:englishforarabic/main.dart';

void main() {
  testWidgets('learn, practice and progress flow', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final store = await Store.open();
    await tester.pumpWidget(EnglishForArabic(store: store));
    await tester.pumpAndSettle();
    expect(find.text('Sounds'), findsOneWidget);
    await tester.tap(find.text('Words'));
    await tester.pumpAndSettle();
    expect(find.text('${english.words.length} words'), findsOneWidget);

    await tester.tap(find.text('Practice'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Grammar quiz (choose)'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Question 1 of 10'), findsOneWidget);
    await tester.tap(find.byType(OutlinedButton).first);
    await tester.pumpAndSettle();
    expect(find.text('Next'), findsOneWidget);
    var seenAny = false;
    for (var i = 0; i < english.quiz.length; i++) {
      if (seen(store, 'eng', i, 3)) seenAny = true;
    }
    expect(seenAny, true);

    await tester.tap(find.text('Progress'));
    await tester.pumpAndSettle();
    expect(
      find.textContaining('Seen 1 of ${english.quiz.length}'),
      findsOneWidget,
    );

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(localeNames['ar']!));
    await tester.pumpAndSettle();
    expect(find.text(S('ar').t('tab_settings')), findsWidgets);
  });
}
