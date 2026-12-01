import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';
import '../../../i18n/strings.g.dart';

class DocumentDateField extends StatelessWidget {
  const DocumentDateField({
    super.key,
    required this.label,
    required this.placeholder,
    required this.selectedDate,
    required this.onDateChanged,
    required this.firstDate,
    required this.lastDate,
    this.initialDate,
    this.enabled = true,
    this.isRequired = false,
    this.errorText,
  });

  final String label;
  final String placeholder;

  final DateTime? selectedDate;
  final DateTime? initialDate;

  final DateTime firstDate;
  final DateTime lastDate;

  final ValueChanged<DateTime?> onDateChanged;

  final bool enabled;
  final bool isRequired;

  final String? errorText;

  // ==========================================
  // DATE PICKER
  // ==========================================

  Future<void> _pickDate(BuildContext context) async {
    if (!enabled) return;

    final first = DateUtils.dateOnly(firstDate);
    final last = DateUtils.dateOnly(lastDate);

    var initial = DateUtils.dateOnly(
      selectedDate ?? initialDate ?? DateTime.now(),
    );

    // Keep the initial date within the allowed range.
    if (initial.isBefore(first)) {
      initial = first;
    }

    if (initial.isAfter(last)) {
      initial = last;
    }

    final pickedDate = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: first,
      lastDate: last,
    );

    if (!context.mounted || pickedDate == null) return;

    onDateChanged(DateUtils.dateOnly(pickedDate));
  }

  // ==========================================
  // MAIN WIDGET
  // ==========================================

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final semantic = AppSemanticColors.of(context);
    final t = Translations.of(context).documents.expiry;

    final hasDate = selectedDate != null;

    final displayText = hasDate
        ? MaterialLocalizations.of(context).formatMediumDate(selectedDate!)
        : placeholder;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // FIELD LABEL
        Text(
          isRequired ? '$label *' : label,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: AppSpacing.sm),

        // DATE FIELD
        Material(
          color: semantic.inputSurface,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadii.input),

            side: BorderSide(
              color: errorText != null ? colors.error : colors.outlineVariant,
            ),
          ),

          clipBehavior: Clip.antiAlias,

          child: Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: enabled ? () => _pickDate(context) : null,

                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),

                    child: Row(
                      children: [
                        Icon(
                          Icons.calendar_today_outlined,
                          size: 20,
                          color: enabled
                              ? colors.primary
                              : colors.onSurfaceVariant,
                        ),

                        const SizedBox(width: AppSpacing.md),

                        Expanded(
                          child: Text(
                            displayText,

                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: hasDate && enabled
                                  ? colors.onSurface
                                  : colors.onSurfaceVariant,

                              fontWeight: hasDate
                                  ? FontWeight.w500
                                  : FontWeight.normal,
                            ),
                          ),
                        ),

                        if (!hasDate || isRequired)
                          Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: colors.onSurfaceVariant,
                          ),
                      ],
                    ),
                  ),
                ),
              ),

              // CLEAR OPTIONAL DATE
              if (hasDate && !isRequired)
                IconButton(
                  onPressed: enabled ? () => onDateChanged(null) : null,

                  tooltip: t.clearDate,

                  icon: Icon(
                    Icons.close_rounded,
                    size: 20,
                    color: colors.onSurfaceVariant,
                  ),
                ),
            ],
          ),
        ),

        // VALIDATION ERROR
        if (errorText != null) ...[
          const SizedBox(height: AppSpacing.sm),

          Text(
            errorText!,
            style: theme.textTheme.bodySmall?.copyWith(color: colors.error),
          ),
        ],
      ],
    );
  }
}
