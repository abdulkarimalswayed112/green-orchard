import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green_orchard/core/localization.dart';

void main() {
  const arabic = AppStrings(Locale('ar'));
  const english = AppStrings(Locale('en'));

  test('Store brand keeps its original spelling in either language', () {
    expect(arabic.text('Green Orchard Market'), 'Green Orchard Market');
    expect(english.text('Green Orchard Market'), 'Green Orchard Market');
  });

  test('Categories translate by name while preserving unknown catalog names',
      () {
    expect(arabic.categoryName('Healthy Snacks'),
        '\u0648\u062c\u0628\u0627\u062a \u062e\u0641\u064a\u0641\u0629 \u0635\u062d\u064a\u0629');
    expect(arabic.categoryName('Fresh Organic Fruits'),
        '\u0641\u0648\u0627\u0643\u0647 \u0639\u0636\u0648\u064a\u0629 \u0637\u0627\u0632\u062c\u0629');
    expect(arabic.categoryName('Cold Pressed Juices'),
        '\u0639\u0635\u0627\u0626\u0631 \u0645\u0639\u0635\u0648\u0631\u0629 \u0639\u0644\u0649 \u0627\u0644\u0628\u0627\u0631\u062f');
    expect(arabic.categoryName('  FRESH   FRUITS  '),
        '\u0641\u0648\u0627\u0643\u0647 \u0637\u0627\u0632\u062c\u0629');
    expect(english.categoryName('Fresh Fruits'), 'Fresh Fruits');
    expect(arabic.categoryName('New Category'), 'New Category');
  });
}
