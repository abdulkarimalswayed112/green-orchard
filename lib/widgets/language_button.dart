import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/localization.dart';
import '../providers/locale_provider.dart';

class LanguageButton extends StatelessWidget {
  const LanguageButton({super.key});

  @override
  Widget build(BuildContext context) => PopupMenuButton<String>(
        tooltip: context.tr('Language'),
        icon: const Icon(Icons.language_rounded),
        initialValue: Localizations.localeOf(context).languageCode,
        onSelected: (code) async {
          try {
            await context.read<LocaleProvider>().setLanguage(code);
          } catch (_) {
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content:
                    Text(context.tr('Something went wrong. Please try again.')),
              ));
            }
          }
        },
        itemBuilder: (_) => const [
          PopupMenuItem(value: 'ar', child: Text('العربية')),
          PopupMenuItem(value: 'en', child: Text('English')),
        ],
      );
}
