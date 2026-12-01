import 'package:flutter/material.dart';

import '../../../i18n/strings.g.dart';

class DocumentCategoryLocalizer {
  const DocumentCategoryLocalizer._();

  // ==========================================
  // LOCALIZE CATEGORY NAME
  // ==========================================

  static String localize(BuildContext context, String category) {
    final translations = Translations.of(context);
    final categories = translations.documents.categories;

    switch (category) {
      case 'Personal':
        return categories.personal;

      case 'Health':
        return categories.health;

      case 'Identity':
        return categories.identity;

      case 'Vehicle':
        return categories.vehicle;

      case 'Education':
        return categories.education;

      case 'Employment':
        return categories.employment;

      case 'Financial':
        return categories.financial;

      case 'Legal':
        return categories.legal;

      case 'Other':
        return categories.other;

      default:
        return category;
    }
  }

  // ==========================================
  // SEARCHABLE CATEGORY NAME
  // ==========================================

  static String searchableName(BuildContext context, String category) {
    final localizedName = localize(context, category);

    if (localizedName == category) {
      return category;
    }

    return '$category $localizedName';
  }
}
