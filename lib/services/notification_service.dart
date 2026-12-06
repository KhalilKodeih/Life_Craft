import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

import '../database/repositories/document_repository.dart';
import '../database/repositories/growth_repository.dart';
import '../database/repositories/task_repository.dart';
import '../i18n/strings.g.dart';
import '../screens/growth/models/growth_data.dart';
import '../screens/tasks/models/task_model.dart';

enum _ReminderKind { task, document, growth }

typedef _Reminder = ({
  String key,
  String title,
  String body,
  tz.TZDateTime date,
  _ReminderKind kind,
  int? earlyDeadline,
  DateTimeComponents? repeat,
  String? repeatSignature,
});

class NotificationService {
  NotificationService._();
  static final instance = NotificationService._();
  final _plugin = FlutterLocalNotificationsPlugin();
  bool _ready = false;
  Future<void> _queue = Future.value();
  static const _prefix = 'lifecraft-reminder:';
  static const _leadTime = Duration(minutes: 15);
  ValueChanged<String>? _notificationTapHandler;
  String? _pendingNotificationPayload;
  late RegExp _passportName;
  Map<String, int> _scheduledEarlyReminders = {};
  File? _earlyRemindersFile;

  void setNotificationTapHandler(ValueChanged<String>? handler) {
    _notificationTapHandler = handler;
    final payload = _pendingNotificationPayload;
    if (handler != null && payload != null) {
      _pendingNotificationPayload = null;
      handler(payload);
    }
  }

  void _handleNotificationTap(NotificationResponse response) {
    final payload = response.payload;
    if (payload == null) return;

    final handler = _notificationTapHandler;
    if (handler == null) {
      _pendingNotificationPayload = payload;
    } else {
      handler(payload);
    }
  }

  Future<void> initialize() async {
    if (kIsWeb ||
        ![
          TargetPlatform.android,
          TargetPlatform.iOS,
        ].contains(defaultTargetPlatform)) {
      return;
    }
    try {
      tz.initializeTimeZones();
      await initializeDateFormatting();
      await _refreshTimezone();
      await _plugin.initialize(
        settings: const InitializationSettings(
          android: AndroidInitializationSettings('@mipmap/ic_launcher'),
          iOS: DarwinInitializationSettings(
            requestAlertPermission: false,
            requestBadgePermission: false,
            requestSoundPermission: false,
          ),
        ),
        onDidReceiveNotificationResponse: _handleNotificationTap,
      );
      final launchDetails = await _plugin.getNotificationAppLaunchDetails();
      if (launchDetails?.didNotificationLaunchApp == true) {
        final payload = launchDetails?.notificationResponse?.payload;
        if (payload != null) _pendingNotificationPayload = payload;
      }
      await _loadEarlyReminders();

      final english = await AppLocale.en.build();
      final arabic = await AppLocale.ar.build();
      _passportName = RegExp(
        '${english.notifications.passportNamePattern}|'
        '${arabic.notifications.passportNamePattern}',
        caseSensitive: false,
      );

      _ready = true;
      final android = _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      await android?.requestNotificationsPermission();
      if (android != null &&
          await android.canScheduleExactNotifications() != true) {
        await android.requestExactAlarmsPermission();
      }
      await _plugin
          .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin
          >()
          ?.requestPermissions(alert: true, badge: true, sound: true);
    } catch (e) {
      debugPrint('Notification initialization failed: $e');
    }
  }

  Future<void> _refreshTimezone() async {
    final zone = await FlutterTimezone.getLocalTimezone();
    tz.setLocalLocation(tz.getLocation(zone.identifier));
  }

  // Remember early reminders after Android or iOS removes them from its queue.
  // Otherwise a refresh inside the last 15 minutes would schedule a second alert.
  Future<void> _loadEarlyReminders() async {
    try {
      final directory = await getApplicationSupportDirectory();
      final file = File(
        '${directory.path}/lifecraft_early_task_reminders.json',
      );
      _earlyRemindersFile = file;
      if (await file.exists()) {
        final stored =
            jsonDecode(await file.readAsString()) as Map<String, dynamic>;
        _scheduledEarlyReminders = {
          for (final entry in stored.entries)
            if (entry.value is int) entry.key: entry.value as int,
        };
      }
    } catch (error) {
      debugPrint('Could not read early task reminders: $error');
    }
  }

  Future<void> _saveEarlyReminders(Map<String, int> updated) async {
    if (mapEquals(_scheduledEarlyReminders, updated)) return;
    _scheduledEarlyReminders = updated;
    final file = _earlyRemindersFile;
    if (file == null) return;
    try {
      final temporary = File('${file.path}.tmp');
      await temporary.writeAsString(jsonEncode(updated), flush: true);
      await temporary.rename(file.path);
    } catch (error) {
      debugPrint('Could not save early task reminders: $error');
    }
  }

  // Serialize refreshes; database mutations remain successful if scheduling fails.
  Future<void> refresh() {
    if (!_ready) return Future.value();
    _queue = _queue.then((_) async {
      try {
        await _reconcile();
      } catch (e) {
        debugPrint('Notification refresh failed: $e');
      }
    });
    return _queue;
  }

  Future<void> _reconcile() async {
    await _refreshTimezone();
    final tasks = await TaskRepository().getAllTasks();
    final documents = await DocumentRepository().getAllDocuments();
    final locale = LocaleSettings.currentLocale;
    final messages = locale.translations.notifications;
    final pending = await _plugin.pendingNotificationRequests();
    final previous = <String, PendingNotificationRequest>{};
    final otherIds = <int>{};
    final duplicateIds = <int>[];
    for (final request in pending) {
      final payload = request.payload;
      if (payload == null || !payload.startsWith(_prefix)) {
        otherIds.add(request.id);
        continue;
      }
      final key = payload.substring(_prefix.length).split('|').first;
      final duplicate = previous[key];
      if (duplicate != null) duplicateIds.add(duplicate.id);
      previous[key] = request;
    }
    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    final exact = await android?.canScheduleExactNotifications() ?? false;
    final now = tz.TZDateTime.now(tz.local);
    final timeFormat = DateFormat.jm(locale.languageCode);
    final earlyReminders = <String, int>{};
    final reminders = <_Reminder>[];
    for (final task in tasks) {
      if (task.isCompleted) continue;
      final due = task.dueDate.toLocal();
      final time = task.dueTime;
      final endOfDay = time == null && !task.reminder;
      final deadline = tz.TZDateTime(
        tz.local,
        due.year,
        due.month,
        due.day,
        time?.hour ?? (endOfDay ? 21 : 9),
        time?.minute ?? 0,
      );
      final key = 'task:${task.id}';
      final deadlineMillis = deadline.millisecondsSinceEpoch;
      final deadlineIsFuture = deadline.isAfter(now);
      final early = deadline.subtract(_leadTime);
      final previousPayload = previous[key]?.payload;
      final pendingEarly =
          previousPayload?.startsWith(
            '$_prefix$key|${early.millisecondsSinceEpoch}|',
          ) ??
          false;
      final pendingAtDueTime =
          previousPayload?.startsWith('$_prefix$key|$deadlineMillis|') ?? false;
      final wantsEarly = task.reminder && time != null;
      final earlyIsPast = !early.isAfter(now);
      if (time != null &&
          earlyIsPast &&
          deadlineIsFuture &&
          (pendingEarly || _scheduledEarlyReminders[key] == deadlineMillis)) {
        earlyReminders[key] = deadlineMillis;
      }
      if (wantsEarly &&
          earlyIsPast &&
          !pendingEarly &&
          earlyReminders.containsKey(key)) {
        continue;
      }
      final notifyEarly = wantsEarly && (!earlyIsPast || pendingEarly);
      final date = notifyEarly ? early : deadline;
      // Leave an already registered alarm in the queue until the OS handles it.
      final wasPending = notifyEarly ? pendingEarly : pendingAtDueTime;
      if (!deadlineIsFuture && !wasPending) continue;
      final formattedTime = timeFormat.format(deadline);
      final body = switch ((time != null, endOfDay, notifyEarly)) {
        (false, true, _) => messages.tasks.endOfDay,
        (false, false, _) => messages.tasks.dateOnly,
        (true, _, true) => messages.tasks.beforeDue(time: formattedTime),
        (true, _, false) => messages.tasks.dueNow(time: formattedTime),
      };
      reminders.add((
        key: key,
        title: task.title,
        body: body,
        date: date,
        kind: _ReminderKind.task,
        earlyDeadline: notifyEarly ? deadlineMillis : null,
        repeat: null,
        repeatSignature: null,
      ));
    }
    final expiryDateFormat = DateFormat.yMMMd(locale.languageCode);
    final documentMessages = messages.documents;
    for (final doc in documents) {
      if (!doc.hasActiveReminders) continue;
      final expiry = doc.expiryDate!;
      final isPassport =
          _passportName.hasMatch(doc.category) ||
          _passportName.hasMatch(doc.title);
      final formattedExpiry = expiryDateFormat.format(expiry);
      for (var months = isPassport ? 6 : 1; months >= 1; months--) {
        final date = _documentReminderDate(expiry, months);
        if (!date.isAfter(now)) continue;
        reminders.add((
          key: 'document:${doc.id}:month:$months',
          title: doc.title,
          body: switch ((isPassport, months)) {
            (true, 6) => documentMessages.passportSixMonths(
              expiry: formattedExpiry,
            ),
            (true, 5) => documentMessages.passportFiveMonths(
              expiry: formattedExpiry,
            ),
            (true, 4) => documentMessages.passportFourMonths(
              expiry: formattedExpiry,
            ),
            (true, 3) => documentMessages.passportThreeMonths(
              expiry: formattedExpiry,
            ),
            (true, 2) => documentMessages.passportTwoMonths(
              expiry: formattedExpiry,
            ),
            (true, 1) => documentMessages.passportOneMonth(
              expiry: formattedExpiry,
            ),
            _ => documentMessages.expiry(expiry: formattedExpiry),
          },
          date: date,
          kind: _ReminderKind.document,
          earlyDeadline: null,
          repeat: null,
          repeatSignature: null,
        ));
      }
    }
    reminders.addAll(await _growthReminders(now, tasks, locale));
    reminders.sort((a, b) {
      final order = a.date.compareTo(b.date);
      return order == 0 ? a.key.compareTo(b.key) : order;
    });
    final capacity =
        (defaultTargetPlatform == TargetPlatform.iOS ? 64 : 450) -
        otherIds.length;
    final selected = reminders.take(capacity > 0 ? capacity : 0).toList();
    final selectedKeys = selected.map((item) => item.key).toSet();
    for (final id in duplicateIds) {
      await _plugin.cancel(id: id);
    }
    for (final entry in previous.entries) {
      if (selectedKeys.contains(entry.key)) {
        otherIds.add(entry.value.id);
      } else {
        await _plugin.cancel(id: entry.value.id);
      }
    }

    for (final item in selected) {
      final old = previous[item.key];
      final earlyDeadline = item.earlyDeadline;
      final payload =
          '$_prefix${item.key}|'
          '${item.repeatSignature ?? item.date.millisecondsSinceEpoch}|$exact';
      if (old?.payload == payload &&
          old?.title == item.title &&
          old?.body == item.body) {
        if (earlyDeadline != null &&
            earlyDeadline > now.millisecondsSinceEpoch) {
          earlyReminders[item.key] = earlyDeadline;
        }
        continue;
      }
      if (!item.date.isAfter(tz.TZDateTime.now(tz.local))) continue;
      var id = old?.id ?? 17;
      if (old == null) {
        for (final unit in item.key.codeUnits) {
          id = (id * 31 + unit) & 0x7fffffff;
        }
        while (otherIds.contains(id)) {
          id = (id + 1) & 0x7fffffff;
        }
        otherIds.add(id);
      }
      final (channelId, channelName) = switch (item.kind) {
        _ReminderKind.task => ('task_reminders', messages.tasks.channelName),
        _ReminderKind.document => (
          'document_reminders',
          messages.documents.channelName,
        ),
        _ReminderKind.growth => (
          'growth_reminders',
          messages.growth.channelName,
        ),
      };
      final details = NotificationDetails(
        android: AndroidNotificationDetails(
          channelId,
          channelName,
          importance: Importance.high,
          priority: Priority.high,
          visibility: NotificationVisibility.private,
        ),
        iOS: const DarwinNotificationDetails(),
      );
      try {
        await _plugin.zonedSchedule(
          id: id,
          title: item.title,
          body: item.body,
          scheduledDate: item.date,
          notificationDetails: details,
          androidScheduleMode: exact
              ? AndroidScheduleMode.exactAllowWhileIdle
              : AndroidScheduleMode.inexactAllowWhileIdle,
          payload: payload,
          matchDateTimeComponents: item.repeat,
        );
        if (earlyDeadline != null) earlyReminders[item.key] = earlyDeadline;
        debugPrint('Scheduled ${item.key} at ${item.date}');
      } catch (e) {
        debugPrint('Reminder scheduling failed for ${item.key}: $e');
        if (old != null && old.payload != payload) {
          await _plugin.cancel(id: id);
        }
      }
    }
    await _saveEarlyReminders(earlyReminders);
  }

  Future<List<_Reminder>> _growthReminders(
    tz.TZDateTime now,
    List<Task> tasks,
    AppLocale locale,
  ) async {
    final repository = GrowthRepository.instance;
    final growth = await repository.load();
    final messages = locale.translations.notifications.growth;
    final reminders = <_Reminder>[];

    for (final habit in growth.habits) {
      final minutes = habit.reminderMinutes;
      final schedule = habit.scheduleOn(growthDayKey(now));
      if (minutes == null || habit.archivedFrom != null || schedule == null) {
        continue;
      }
      if (schedule == HabitSchedule.daily) {
        reminders.add(
          _growthReminder(
            now,
            'habit:${habit.id}',
            habit.title,
            messages.habit,
            minutes,
          ),
        );
      } else {
        for (var day = DateTime.monday; day <= DateTime.friday; day++) {
          reminders.add(
            _growthReminder(
              now,
              'habit:${habit.id}',
              habit.title,
              messages.habit,
              minutes,
              weekday: day,
            ),
          );
        }
      }
    }

    final targets = growth.targets.where(
      (target) => target.reminderMinutes != null,
    );
    if (targets.isEmpty) return reminders;

    final archived = await repository.archivedTaskIds();
    final currentIds = tasks.map((task) => task.id).toSet();
    final completedIds = {
      ...archived.difference(currentIds),
      for (final task in tasks)
        if (task.isCompleted) task.id,
    };
    final countFormat = NumberFormat.decimalPattern(locale.languageCode);

    for (final target in targets) {
      final completed = target.effectiveCompleted(completedIds);
      if (completed >= target.target) continue;

      final done = countFormat.format(completed);
      final total = countFormat.format(target.target);
      final body = switch (target.type) {
        GrowthTargetType.goal => messages.goal(done: done, target: total),
        GrowthTargetType.skill => messages.skill(done: done, target: total),
      };

      reminders.add(
        _growthReminder(
          now,
          '${target.type.name}:${target.id}',
          target.title,
          body,
          target.reminderMinutes!,
        ),
      );
    }
    return reminders;
  }

  _Reminder _growthReminder(
    tz.TZDateTime now,
    String key,
    String title,
    String body,
    int minutes, {
    int? weekday,
  }) {
    final hour = minutes ~/ 60;
    final minute = minutes % 60;
    for (var offset = 0; ; offset++) {
      final day = DateTime.utc(now.year, now.month, now.day + offset);
      if (weekday != null && day.weekday != weekday) continue;
      final date = tz.TZDateTime(
        now.location,
        day.year,
        day.month,
        day.day,
        hour,
        minute,
      );
      // Keep the intended wall time if the first candidate falls in a DST gap.
      if (date.hour != hour || date.minute != minute || !date.isAfter(now)) {
        continue;
      }
      final recurrence = weekday?.toString() ?? 'daily';
      return (
        key: 'growth:$key:$recurrence',
        title: title,
        body: body,
        date: date,
        kind: _ReminderKind.growth,
        earlyDeadline: null,
        repeat: weekday == null
            ? DateTimeComponents.time
            : DateTimeComponents.dayOfWeekAndTime,
        // A recurring alarm should stay registered after its first occurrence.
        repeatSignature: '${now.location.name}:$minutes:$recurrence',
      );
    }
  }

  tz.TZDateTime _documentReminderDate(DateTime expiry, int months) {
    // Clamp the day to the target month (e.g. March 31 → February 28 or 29).
    final month = DateTime.utc(expiry.year, expiry.month - months);
    final lastDay = DateTime.utc(month.year, month.month + 1, 0).day;
    final day = expiry.day <= lastDay ? expiry.day : lastDay;
    return tz.TZDateTime(tz.local, month.year, month.month, day, 9);
  }
}
