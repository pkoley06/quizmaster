import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

IconData quizIcon(String name) => switch (name) {
      'code' => Icons.code_rounded,
      'public' => Icons.public_rounded,
      'language' => Icons.language_rounded,
      'bolt' => Icons.bolt_rounded,
      _ => Icons.quiz_rounded,
    };

/// Icon-tile gradient per quiz (indigo/violet, emerald, amber).
Gradient quizGradient(String id, AppColors c) => switch (id) {
      'gk' => c.emeraldGradient,
      'web' => c.amberGradient,
      _ => c.heroGradient,
    };

/// Tinted background + foreground for the "5 Qs" chip of a quiz card.
(Color bg, Color fg) quizChipColors(String id, AppColors c) => switch (id) {
      'gk' => (c.successContainer, c.onSuccess),
      'web' => (c.warningContainer, c.onWarning),
      _ => (c.brandSoft, c.brand),
    };
