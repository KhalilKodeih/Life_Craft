import 'package:flutter/material.dart';

import '../../i18n/strings.g.dart';
import '../../theme/app_theme.dart';

class GrowthPage extends StatelessWidget {
  const GrowthPage({super.key});

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context);
    final colors = Theme.of(context).colorScheme;
    final semantic = AppSemanticColors.of(context);

    return SafeArea(
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: semantic.primarySoft,
                borderRadius: BorderRadius.circular(AppRadii.card),
              ),
              child: Icon(Icons.trending_up, size: 36, color: colors.primary),
            ),

            const SizedBox(height: AppSpacing.lg),

            Text(
              translations.growth.comingSoon,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: colors.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
