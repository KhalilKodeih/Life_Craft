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
import '../database/repositories/task_repository.dart';
import '../i18n/strings.g.dart';

class NotificationService {
  NotificationService._();
  static final instance = NotificationService._();
  final _plugin = FlutterLocalNotificationsPlugin();
  bool _ready = false;
  Future<void> _queue = Future.value();
  static const _prefix = 'lifecraft-reminder:';
  static const _leadTime = Duration(minutes: 15);
  Map<String, int> _scheduledEarlyReminders = {};
  File? _earlyRemindersFile;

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
      );
      await _loadEarlyReminders();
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
    final ar = LocaleSettings.currentLocale == AppLocale.ar;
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
    final timeFormat = DateFormat.jm(ar ? 'ar' : 'en');
    final earlyReminders = <String, int>{};
    final reminders =
        <
          ({
            String key,
            String title,
            String body,
            tz.TZDateTime date,
            bool document,
            int? earlyDeadline,
          })
        >[];
    for (final task in tasks) {
      if (task.isCompleted) continue;
      final due = task.dueDate.toLocal();
      final time = task.dueTime;
      final deadline = tz.TZDateTime(
        tz.local,
        due.year,
        due.month,
        due.day,
        time?.hour ?? 9,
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
      final formattedDue = timeFormat.format(deadline);
      final body = notifyEarly
          ? (ar
                ? 'موعد المهمة بعد 15 دقيقة · $formattedDue'
                : 'Due in 15 minutes · $formattedDue')
          : (ar
                ? 'حان موعد المهمة · $formattedDue'
                : 'Due now · $formattedDue');
      reminders.add((
        key: key,
        title: task.title,
        body: body,
        date: date,
        document: false,
        earlyDeadline: notifyEarly ? deadlineMillis : null,
      ));
    }
    for (final doc in documents) {
      if (!doc.hasActiveReminders) continue;
      final expiry = doc.expiryDate!;
      for (final days in [30, 7, 1]) {
        final date = tz.TZDateTime(
          tz.local,
          expiry.year,
          expiry.month,
          expiry.day - days,
          9,
        );
        if (date.isAfter(now)) {
          reminders.add((
            key: 'document:${doc.id}:$days',
            title: ar
                ? 'تذكير بانتهاء صلاحية مستند'
                : 'Document expiry reminder',
            body: ar
                ? 'لديك مستند يقترب موعد انتهاء صلاحيته ($days يوم)'
                : 'A document expires in $days day(s).',
            date: date,
            document: true,
            earlyDeadline: null,
          ));
        }
      }
    }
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
          '$_prefix${item.key}|${item.date.millisecondsSinceEpoch}|$exact';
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
      final details = NotificationDetails(
        android: AndroidNotificationDetails(
          item.document ? 'document_reminders' : 'task_reminders',
          item.document ? 'Document reminders' : 'Task reminders',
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
}
