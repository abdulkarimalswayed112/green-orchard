import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:green_orchard/core/localization.dart';
import 'package:green_orchard/providers/locale_provider.dart';
import 'package:green_orchard/screens/auth/login_screen.dart';
import 'package:green_orchard/screens/home/filter_sheet.dart';
import 'package:green_orchard/widgets/language_button.dart';
import 'package:green_orchard/widgets/order_status.dart';

Widget localizedApp(LocaleProvider provider, Widget child) =>
    ChangeNotifierProvider.value(
      value: provider,
      child: Consumer<LocaleProvider>(
          builder: (_, language, __) => MaterialApp(
                locale: language.locale,
                supportedLocales: AppStrings.supportedLocales,
                localizationsDelegates: const [
                  AppStrings.delegate,
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                home: child,
              )),
    );

void main() {
  late SharedPreferences preferences;
  late LocaleProvider language;
  setUp(() async {
    SharedPreferences.setMockInitialValues({'language_code': 'en'});
    preferences = await SharedPreferences.getInstance();
    language = LocaleProvider(preferences);
  });

  testWidgets('Language menu changes direction and persists the choice',
      (tester) async {
    await tester.pumpWidget(localizedApp(
        language,
        Scaffold(
          appBar: AppBar(actions: const [LanguageButton()]),
          body: const StatusBadge(status: 'Pending'),
        )));
    expect(find.text('Pending'), findsOneWidget);
    await tester.tap(find.byType(LanguageButton));
    await tester.pumpAndSettle();
    await tester.tap(find.text('\u0627\u0644\u0639\u0631\u0628\u064a\u0629'));
    await tester.pumpAndSettle();
    expect(find.text(const AppStrings(Locale('ar')).text('Pending')),
        findsOneWidget);
    expect(Directionality.of(tester.element(find.byType(StatusBadge))),
        TextDirection.rtl);
    expect(LocaleProvider(preferences).locale, const Locale('ar'));

    await tester.tap(find.byType(LanguageButton));
    await tester.pumpAndSettle();
    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();
    expect(find.text('Pending'), findsOneWidget);
    expect(Directionality.of(tester.element(find.byType(StatusBadge))),
        TextDirection.ltr);
    expect(LocaleProvider(preferences).locale, const Locale('en'));
  });

  testWidgets('Arabic filters fit a narrow phone and preserve selected values',
      (tester) async {
    tester.view.physicalSize = const Size(360, 740);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await language.setLanguage('ar');
    await tester.pumpWidget(localizedApp(
        language,
        const Scaffold(
          body: FilterSheet(
              initial: ProductFilter(
                  minPrice: 20, maxPrice: 80, availableOnly: true)),
        )));
    await tester.pumpAndSettle();
    expect(find.text(const AppStrings(Locale('ar')).text('Filters')),
        findsOneWidget);
    expect(tester.widget<RangeSlider>(find.byType(RangeSlider)).values,
        const RangeValues(20, 80));
    expect(tester.widget<SwitchListTile>(find.byType(SwitchListTile)).value,
        isTrue);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Validation messages follow the selected locale', (tester) async {
    await language.setLanguage('ar');
    String? message;
    await tester.pumpWidget(localizedApp(language, Builder(builder: (context) {
      message = validateEmail(context, 'invalid');
      return const SizedBox();
    })));
    expect(message, const AppStrings(Locale('ar')).text('Enter a valid email'));
    await language.setLanguage('en');
    await tester.pumpAndSettle();
    expect(message, 'Enter a valid email');
  });
}
