import 'package:flutter/widgets.dart';

import '../../data/models/localized_text.dart';
import '../../l10n/app_localizations.dart';

extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
  String get langCode => Localizations.localeOf(this).languageCode;

  /// Resolves quiz content in the active app language.
  String tr(LocalizedText t) => t.resolve(langCode);
}
