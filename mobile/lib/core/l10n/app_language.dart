import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_spacing.dart';
import 'generated/app_localizations.dart';

/// The app's languages, each named in its own script so anyone can find theirs.
const appLanguages = <({String code, String name})>[
  (code: 'en', name: 'English'),
  (code: 'hi', name: 'हिन्दी'),
  (code: 'ta', name: 'தமிழ்'),
];

/// The language chosen on this phone, or null to follow the phone's own.
/// Kept across restarts and sign-outs.
class AppLanguage extends Notifier<Locale?> {
  static const _key = 'sitework.language.v1';
  static const _storage = FlutterSecureStorage();

  var _chosen = false;

  @override
  Locale? build() {
    unawaited(_load());
    return null;
  }

  Future<void> _load() async {
    final code = await _storage.read(key: _key);
    // A choice made while loading wins.
    if (_chosen || code == null || !appLanguages.any((language) => language.code == code)) return;
    state = Locale(code);
  }

  Future<void> choose(String code) async {
    _chosen = true;
    state = Locale(code);
    await _storage.write(key: _key, value: code);
  }
}

final appLanguageProvider = NotifierProvider<AppLanguage, Locale?>(AppLanguage.new);

/// English, Hindi or Tamil: one tap switches the whole app.
class LanguagePicker extends ConsumerWidget {
  const LanguagePicker({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final current = Localizations.localeOf(context).languageCode;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.languageTitle, style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: AppSpacing.sm),
        SegmentedButton<String>(
          showSelectedIcon: false,
          segments: [
            for (final language in appLanguages) ButtonSegment(value: language.code, label: Text(language.name)),
          ],
          selected: {current},
          onSelectionChanged: (selection) => ref.read(appLanguageProvider.notifier).choose(selection.first),
        ),
      ],
    );
  }
}
