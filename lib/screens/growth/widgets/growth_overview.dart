import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../i18n/strings.g.dart';
import '../../../theme/app_theme.dart';
import '../models/growth_data.dart';

String growthCount(BuildContext context, int value) =>
    NumberFormat.decimalPattern(Localizations.localeOf(context).toString())
        .format(value);

String growthPercent(BuildContext context, double value) =>
    NumberFormat.percentPattern(Localizations.localeOf(context).toString())
        .format(value);

class GrowthOverview extends StatelessWidget {
  const GrowthOverview({super.key, required this.statistics});

  final HabitStatistics statistics;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _StreakCard(statistics: statistics),
        const SizedBox(height: AppSpacing.lg),
        _WeeklyRhythm(statistics: statistics),
        const SizedBox(height: AppSpacing.lg),
        _ConsistencyCard(statistics: statistics),
      ],
    );
  }
}

class _StreakCard extends StatelessWidget {
  const _StreakCard({required this.statistics});

  final HabitStatistics statistics;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).growth;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final semantic = AppSemanticColors.of(context);
    final foreground = colors.onPrimary;

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadii.card),
        gradient: LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: [
            colors.primary,
            Color.lerp(colors.primary, semantic.paleLavender, 0.18)!,
          ],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    t.streak(days: growthCount(context, statistics.streak())),
                    style: theme.textTheme.headlineSmall?.copyWith(
                      color: foreground,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    t.weeklyCompletion(
                      percent: growthPercent(
                        context,
                        statistics.weeklyCompletion,
                      ),
                    ),
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: foreground,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(t.streakHint, style: TextStyle(color: foreground)),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            CircleAvatar(
              backgroundColor: foreground.withValues(alpha: 0.16),
              foregroundColor: foreground,
              child: const Icon(Icons.bolt_rounded),
            ),
          ],
        ),
      ),
    );
  }
}

class _WeeklyRhythm extends StatelessWidget {
  const _WeeklyRhythm({required this.statistics});

  final HabitStatistics statistics;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).growth;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final semantic = AppSemanticColors.of(context);
    final localizations = MaterialLocalizations.of(context);
    final week = statistics.week;
    final dateFormat = DateFormat.MMMd(
      Localizations.localeOf(context).toString(),
    );

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _OverviewHeading(
              title: t.weeklyRhythm,
              trailing: Text(
                '${dateFormat.format(week.first.date)} – '
                '${dateFormat.format(week.last.date)}',
                style: theme.textTheme.labelSmall,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                for (final day in week)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.xs / 2,
                      ),
                      child: Semantics(
                        label: _describeDay(context, day, statistics.today),
                        excludeSemantics: true,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            vertical: AppSpacing.sm,
                          ),
                          decoration: BoxDecoration(
                            color: day.date == statistics.today
                                ? colors.primaryContainer
                                : semantic.inputSurface,
                            borderRadius: BorderRadius.circular(AppRadii.md),
                            border: Border.all(
                              color: day.date == statistics.today
                                  ? colors.primary
                                  : colors.outline,
                            ),
                          ),
                          child: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: AppSpacing.xs,
                                ),
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(
                                    localizations
                                        .narrowWeekdays[day.date.weekday % 7],
                                    style: theme.textTheme.labelMedium,
                                  ),
                                ),
                              ),
                              const SizedBox(height: AppSpacing.xs),
                              Container(
                                width: 24,
                                height: 24,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: day.complete
                                      ? semantic.completion
                                      : null,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: day.complete
                                        ? semantic.completion
                                        : colors.outline,
                                  ),
                                ),
                                child: day.complete
                                    ? Icon(
                                        Icons.check_rounded,
                                        size: 16,
                                        color: semantic.onCompletion,
                                      )
                                    : Text(
                                        localizations.formatDecimal(
                                          day.date.day,
                                        ),
                                        style: theme.textTheme.labelSmall,
                                      ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ConsistencyCard extends StatelessWidget {
  const _ConsistencyCard({required this.statistics});

  final HabitStatistics statistics;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).growth;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final semantic = AppSemanticColors.of(context);
    final locale = Localizations.localeOf(context).toString();
    final shortWeekday = DateFormat.E(locale);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _OverviewHeading(
              icon: Icons.bar_chart_rounded,
              title: t.consistencyScore,
              trailing: DecoratedBox(
                decoration: AppDecorations.pill(color: semantic.completion),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: AppSpacing.xs,
                    horizontal: AppSpacing.sm,
                  ),
                  child: Text(
                    t.consistencyIndex(
                      percent: growthPercent(context, statistics.consistency),
                    ),
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: semantic.onCompletion,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final day in statistics.week)
                  Expanded(
                    child: Semantics(
                      label: _describeDay(context, day, statistics.today),
                      excludeSemantics: true,
                      child: Column(
                        children: [
                          SizedBox(
                            height: 24,
                            child:
                                day.scheduled > 0 &&
                                    !day.date.isAfter(statistics.today)
                                ? FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: Text(
                                      growthPercent(context, day.progress),
                                      style: theme.textTheme.labelSmall,
                                    ),
                                  )
                                : null,
                          ),
                          Container(
                            width: 22,
                            height: 72,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(AppRadii.sm),
                              color: semantic.progressTrack,
                            ),
                            clipBehavior: Clip.antiAlias,
                            alignment: Alignment.bottomCenter,
                            child: FractionallySizedBox(
                              heightFactor: day.date.isAfter(statistics.today)
                                  ? 0
                                  : day.progress,
                              widthFactor: 1,
                              child: ColoredBox(
                                color: day.date == statistics.today
                                    ? colors.primary
                                    : semantic.progressBackground,
                              ),
                            ),
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.xs,
                            ),
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                shortWeekday.format(day.date),
                                style: theme.textTheme.labelSmall,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
            const Divider(height: AppSpacing.xxl),
            Text(
              t.weeklyCheckIns(
                done: growthCount(context, statistics.weeklyCompleted),
                total: growthCount(context, statistics.weeklyScheduled),
              ),
              style: theme.textTheme.labelMedium,
            ),
            Text(t.consistencyHint, style: theme.textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}

class _OverviewHeading extends StatelessWidget {
  const _OverviewHeading({
    required this.title,
    required this.trailing,
    this.icon,
  });

  final String title;
  final Widget trailing;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        if (icon != null) ...[
          Icon(icon, color: theme.colorScheme.primary),
          const SizedBox(width: AppSpacing.sm),
        ],
        Expanded(child: Text(title, style: theme.textTheme.titleMedium)),
        const SizedBox(width: AppSpacing.sm),
        Flexible(child: trailing),
      ],
    );
  }
}

String _describeDay(BuildContext context, HabitDay day, DateTime today) {
  final t = Translations.of(context).growth;
  final name = MaterialLocalizations.of(context).formatFullDate(day.date);
  if (day.date.isAfter(today)) return t.futureDay(day: name);
  if (day.scheduled == 0) return t.noScheduledHabits(day: name);
  return t.dayProgress(
    day: name,
    done: growthCount(context, day.completed),
    total: growthCount(context, day.scheduled),
  );
}
