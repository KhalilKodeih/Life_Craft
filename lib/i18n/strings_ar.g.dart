///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';
import 'strings.g.dart';

// Path: <root>
class TranslationsAr with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsAr({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.ar,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <ar>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key);

	late final TranslationsAr _root = this; // ignore: unused_field

	@override 
	TranslationsAr $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsAr(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$home$ar home = _Translations$home$ar._(_root);
	@override late final _Translations$navigation$ar navigation = _Translations$navigation$ar._(_root);
	@override late final _Translations$theme$ar theme = _Translations$theme$ar._(_root);
	@override late final _Translations$language$ar language = _Translations$language$ar._(_root);
	@override late final _Translations$growth$ar growth = _Translations$growth$ar._(_root);
	@override late final _Translations$tasks$ar tasks = _Translations$tasks$ar._(_root);
	@override late final _Translations$documents$ar documents = _Translations$documents$ar._(_root);
	@override late final _Translations$notifications$ar notifications = _Translations$notifications$ar._(_root);
}

// Path: home
class _Translations$home$ar implements Translations$home$en {
	_Translations$home$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get readyForToday => 'هل أنت مستعد لليوم؟';
	@override String get goodMorning => 'صباح الخير';
	@override String get goodAfternoon => 'طاب مساؤك';
	@override String get goodEvening => 'مساء الخير';
	@override String get todayTasks => 'مهام اليوم';
	@override String get dailyProgress => 'التقدم اليومي';
	@override String progressDescription({required Object completed, required Object total}) => 'تم إكمال ${completed} من أصل ${total} مهام';
	@override String get viewAll => 'عرض الكل';
	@override String get noTodayTasks => 'لا توجد مهام اليوم';
	@override String get noTodayTasksDescription => 'أضف مهمة للبدء بتنظيم يومك.';
	@override late final _Translations$home$quickActions$ar quickActions = _Translations$home$quickActions$ar._(_root);
}

// Path: navigation
class _Translations$navigation$ar implements Translations$navigation$en {
	_Translations$navigation$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get home => 'الرئيسية';
	@override String get tasks => 'المهام';
	@override String get growth => 'التطور';
	@override String get documents => 'المستندات';
}

// Path: theme
class _Translations$theme$ar implements Translations$theme$en {
	_Translations$theme$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get light => 'فاتح';
	@override String get dark => 'داكن';
	@override String get system => 'النظام';
	@override String get changeTheme => 'تغيير المظهر';
}

// Path: language
class _Translations$language$ar implements Translations$language$en {
	_Translations$language$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get changeLanguage => 'تغيير اللغة';
}

// Path: growth
class _Translations$growth$ar implements Translations$growth$en {
	_Translations$growth$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get reminder => 'التذكير';
	@override String get reminderOff => 'متوقف';
	@override String get removeReminder => 'إيقاف التذكير';
	@override String get logProgress => 'تسجيل تقدّم';
	@override String get logPractice => 'تسجيل جلسة تدريب';
	@override String get undoProgress => 'التراجع عن إدخال يدوي واحد';
	@override String get milestones => 'مراحل الهدف';
	@override String get linkedTasks => 'المهام المرتبطة';
	@override String get linkTasksHint => 'تضيف كل مهمة مرتبطة مكتملة وحدة واحدة إلى تقدّمك.';
	@override String get noTasksToLink => 'أنشئ مهمة في صفحة المهام لربطها هنا.';
	@override String get taskComplete => 'مكتملة';
	@override String get taskPending => 'قيد الانتظار';
	@override String get archivedTask => 'مهمة مكتملة مؤرشفة';
	@override String get unavailableTask => 'مهمة غير متاحة';
	@override String linkedTaskCount({required Object done, required Object total}) => 'اكتملت ${done} من أصل ${total} من المهام المرتبطة';
	@override String weeklyCheckIns({required Object done, required Object total}) => 'اكتمل ${done} من أصل ${total} من تسجيلات العادات المجدولة هذا الأسبوع';
	@override String get retryLinkedTasks => 'إعادة محاولة تحميل المهام المرتبطة';
	@override String streak({required Object days}) => 'سلسلة الاستمرار: ${days} يوم';
	@override String weeklyCompletion({required Object percent}) => 'الإنجاز الأسبوعي: ${percent}';
	@override String get streakHint => 'عدد الأيام المتتالية التي أُنجزت فيها كل العادات المجدولة.';
	@override String get weeklyRhythm => 'الإيقاع الأسبوعي';
	@override String get consistencyScore => 'درجة المواظبة';
	@override String get consistencyHint => 'متوسط الإنجاز اليومي في الأيام المجدولة حتى الآن هذا الأسبوع.';
	@override String consistencyIndex({required Object percent}) => 'المتوسط: ${percent}';
	@override String dayProgress({required Object day, required Object done, required Object total}) => '${day}: أُنجز ${done} من ${total}';
	@override String noScheduledHabits({required Object day}) => '${day}: لا عادات مجدولة';
	@override String futureDay({required Object day}) => '${day}: قادم';
	@override String get todayHabits => 'عادات اليوم';
	@override String get allHabits => 'كل العادات';
	@override String get addHabit => 'عادة جديدة';
	@override String get editHabit => 'تعديل العادة';
	@override String get reorder => 'إعادة الترتيب';
	@override String get finishReorder => 'تم';
	@override String get emptyHabits => 'أضف عادة لتبدأ بتتبّع أسبوعك.';
	@override String get noHabitsToday => 'لا عادات مجدولة اليوم.';
	@override String get daily => 'يوميًا';
	@override String get weekdays => 'من الاثنين إلى الجمعة';
	@override String get schedule => 'الجدول';
	@override String habitStreak({required Object days}) => 'الاستمرار: ${days} يوم';
	@override String get goals => 'الأهداف الرئيسية';
	@override String get newGoal => 'هدف جديد';
	@override String get editGoal => 'تعديل الهدف';
	@override String get emptyGoals => 'أضف هدفًا لتتبُّع تقدّمك.';
	@override String get skills => 'تطوير المهارات';
	@override String get newSkill => 'مهارة جديدة';
	@override String get editSkill => 'تعديل المهارة';
	@override String get emptySkills => 'أضف مهارة لتتبُّع تدريبك.';
	@override String goalProgress({required Object done, required Object target}) => '${done} من ${target}';
	@override String skillProgress({required Object done, required Object target}) => 'جلسات التدريب: ${done} من ${target}';
	@override String percentComplete({required Object percent}) => 'الإنجاز: ${percent}';
	@override String get target => 'العدد المستهدف';
	@override String get completed => 'العدد المُنجز';
	@override String get targetSessions => 'جلسات التدريب المستهدفة';
	@override String get completedSessions => 'جلسات التدريب المُنجزة';
	@override String get name => 'الاسم';
	@override String get nameRequired => 'أدخل اسمًا.';
	@override String get targetRequired => 'أدخل عددًا صحيحًا أكبر من صفر.';
	@override String get completedInvalid => 'أدخل عددًا صحيحًا من صفر إلى العدد المستهدف.';
	@override String get save => 'حفظ';
	@override String get cancel => 'إلغاء';
	@override String get edit => 'تعديل';
	@override String get delete => 'حذف';
	@override String get deleteTitle => 'هل تريد حذف هذا العنصر؟';
	@override String deleteMessage({required Object name}) => 'ستتم إزالة «${name}».';
	@override String get loadFailed => 'تعذّر تحميل بيانات التطوّر.';
	@override String get reminderItemMissing => 'لم يعد عنصر التطوّر هذا موجودًا.';
	@override String get saveFailed => 'تعذّر حفظ التغيير.';
	@override String get retry => 'إعادة المحاولة';
	@override String get quote => 'الخطوات الصغيرة المتكررة تبني عادات تدوم.';
}

// Path: tasks
class _Translations$tasks$ar implements Translations$tasks$en {
	_Translations$tasks$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get addTask => 'إضافة مهمة';
	@override String get addNewTask => 'إضافة مهمة جديدة';
	@override String get taskTitle => 'عنوان المهمة';
	@override String get taskTitleHint => 'أدخل عنوان المهمة...';
	@override String get taskTitleRequired => 'يرجى إدخال عنوان المهمة';
	@override String get searchHint => 'ابحث عن المهام بالعنوان أو الوسم...';
	@override String get myTasks => 'مهامي';
	@override String taskSaved({required Object title}) => 'تم حفظ المهمة "${title}" بنجاح!';
	@override String get taskSaveError => 'تعذر حفظ المهمة. حاول مرة أخرى.';
	@override String get taskUpdateError => 'تعذر تحديث المهمة. حاول مرة أخرى.';
	@override String get priority => 'الأولوية';
	@override String get noTasks => 'لا توجد مهام';
	@override String get noTasksDescription => 'أضف مهمة للبدء.';
	@override String get noMatchingTasks => 'لا توجد مهام مطابقة';
	@override String get noMatchingTasksDescription => 'جرّب تغيير عوامل التصفية أو البحث.';
	@override String get taskLoadError => 'تعذر تحميل المهام. حاول مرة أخرى.';
	@override String get reminderTaskMissing => 'لم تعد هذه المهمة موجودة.';
	@override String get retry => 'إعادة المحاولة';
	@override String get pastDateError => 'لا يمكن أن يكون تاريخ الاستحقاق في الماضي.';
	@override late final _Translations$tasks$priorities$ar priorities = _Translations$tasks$priorities$ar._(_root);
	@override String get category => 'الفئة / الوسوم';
	@override String get addCategory => 'إضافة فئة';
	@override String get categoryNameRequired => 'يرجى إدخال اسم الفئة';
	@override String get addCategoryAction => 'إضافة';
	@override String get categoryNameConflict => 'اسم الفئة محجوز أو موجود بالفعل';
	@override String get categoryCreateError => 'تعذر إضافة الفئة';
	@override late final _Translations$tasks$categories$ar categories = _Translations$tasks$categories$ar._(_root);
	@override String get dueDate => 'تاريخ الاستحقاق';
	@override String get dueTime => 'وقت الاستحقاق';
	@override String get taskDescription => 'وصف المهمة';
	@override String get taskDescriptionHint => 'أدخل وصف المهمة (اختياري)';
	@override String get editTask => 'تعديل المهمة';
	@override String get saveChanges => 'حفظ التغييرات';
	@override String get deleteTask => 'حذف المهمة';
	@override String get deleteConfirmationTitle => 'حذف المهمة؟';
	@override String get deleteConfirmationMessage => 'هل أنت متأكد من حذف هذه المهمة؟ لا يمكن التراجع عن هذا الإجراء.';
	@override String get cancel => 'إلغاء';
	@override String get delete => 'حذف';
	@override String taskUpdated({required Object title}) => 'تم تحديث المهمة "${title}" بنجاح!';
	@override String taskDeleted({required Object title}) => 'تم حذف المهمة "${title}" بنجاح!';
	@override String get taskDeleteError => 'تعذر حذف المهمة. يرجى المحاولة مرة أخرى.';
	@override String get noDueTime => 'لم يتم تحديد وقت';
	@override String get clearDueTime => 'إزالة الوقت';
	@override String get optional => 'اختياري';
	@override String get localReminder => 'تذكير محلي دون إنترنت';
	@override String get reminderDescription => 'إشعار قبل 15 دقيقة';
	@override String get saveTask => 'حفظ المهمة';
	@override String get close => 'إغلاق';
	@override String get overdue => 'متأخرة';
	@override String daysOverdue({required Object days}) => 'عدد أيام التأخير: ${days}';
	@override String get justOverdue => 'متأخرة للتو';
	@override String get oneMinuteOverdue => 'متأخرة دقيقة واحدة';
	@override String minutesOverdue({required Object minutes}) => 'مدة التأخير بالدقائق: ${minutes}';
	@override String get oneHourOverdue => 'متأخرة ساعة واحدة';
	@override String hoursOverdue({required Object hours}) => 'مدة التأخير بالساعات: ${hours}';
	@override String get oneDayOverdue => 'متأخرة يومًا واحدًا';
	@override late final _Translations$tasks$filters$ar filters = _Translations$tasks$filters$ar._(_root);
}

// Path: documents
class _Translations$documents$ar implements Translations$documents$en {
	_Translations$documents$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'المستندات';
	@override String get myDocuments => 'مستنداتي';
	@override String documentCount({required Object count, required Object total}) => '${count} من أصل ${total}';
	@override String get addDocument => 'إضافة مستند';
	@override String get addNewDocument => 'إضافة مستند جديد';
	@override String get editDocument => 'تعديل المستند';
	@override String get deleteDocument => 'حذف المستند';
	@override String get renewDocument => 'تجديد المستند';
	@override String get viewDocument => 'عرض المستند';
	@override String get documentTitle => 'عنوان المستند';
	@override String get documentTitleHint => 'أدخل عنوان المستند...';
	@override String get documentNumber => 'رقم المستند';
	@override String get documentNumberHint => 'أدخل رقم المستند (اختياري)';
	@override String get category => 'التصنيف';
	@override String get optional => 'اختياري';
	@override late final _Translations$documents$actions$ar actions = _Translations$documents$actions$ar._(_root);
	@override late final _Translations$documents$storage$ar storage = _Translations$documents$storage$ar._(_root);
	@override late final _Translations$documents$search$ar search = _Translations$documents$search$ar._(_root);
	@override late final _Translations$documents$filters$ar filters = _Translations$documents$filters$ar._(_root);
	@override late final _Translations$documents$categories$ar categories = _Translations$documents$categories$ar._(_root);
	@override late final _Translations$documents$categoryManagement$ar categoryManagement = _Translations$documents$categoryManagement$ar._(_root);
	@override late final _Translations$documents$expiry$ar expiry = _Translations$documents$expiry$ar._(_root);
	@override late final _Translations$documents$reminders$ar reminders = _Translations$documents$reminders$ar._(_root);
	@override late final _Translations$documents$filePicker$ar filePicker = _Translations$documents$filePicker$ar._(_root);
	@override late final _Translations$documents$forms$ar forms = _Translations$documents$forms$ar._(_root);
	@override late final _Translations$documents$renewal$ar renewal = _Translations$documents$renewal$ar._(_root);
	@override late final _Translations$documents$emptyStates$ar emptyStates = _Translations$documents$emptyStates$ar._(_root);
	@override late final _Translations$documents$dialogs$ar dialogs = _Translations$documents$dialogs$ar._(_root);
	@override late final _Translations$documents$validation$ar validation = _Translations$documents$validation$ar._(_root);
	@override late final _Translations$documents$messages$ar messages = _Translations$documents$messages$ar._(_root);
	@override late final _Translations$documents$errors$ar errors = _Translations$documents$errors$ar._(_root);
}

// Path: notifications
class _Translations$notifications$ar implements Translations$notifications$en {
	_Translations$notifications$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$notifications$growth$ar growth = _Translations$notifications$growth$ar._(_root);
	@override String get passportNamePattern => 'جواز(?:ات)?\\s+(?:ال)?سفر';
	@override late final _Translations$notifications$tasks$ar tasks = _Translations$notifications$tasks$ar._(_root);
	@override late final _Translations$notifications$documents$ar documents = _Translations$notifications$documents$ar._(_root);
}

// Path: home.quickActions
class _Translations$home$quickActions$ar implements Translations$home$quickActions$en {
	_Translations$home$quickActions$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get task => 'مهمة';
	@override String get goal => 'هدف';
	@override String get document => 'مستند';
}

// Path: tasks.priorities
class _Translations$tasks$priorities$ar implements Translations$tasks$priorities$en {
	_Translations$tasks$priorities$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get low => 'منخفضة';
	@override String get medium => 'متوسطة';
	@override String get high => 'عالية';
}

// Path: tasks.categories
class _Translations$tasks$categories$ar implements Translations$tasks$categories$en {
	_Translations$tasks$categories$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get work => 'العمل';
	@override String get study => 'الدراسة';
	@override String get health => 'الصحة';
	@override String get personal => 'شخصي';
	@override String get other => 'أخرى';
}

// Path: tasks.filters
class _Translations$tasks$filters$ar implements Translations$tasks$filters$en {
	_Translations$tasks$filters$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'عوامل التصفية';
	@override String get dueDateRange => 'نطاق تاريخ الاستحقاق';
	@override String get selectDateRange => 'اختر نطاقًا زمنيًا';
	@override String dateRangeValue({required Object start, required Object end}) => '${start} إلى ${end}';
	@override String get clearDateRange => 'مسح النطاق الزمني';
	@override String get reset => 'إعادة ضبط';
	@override String get apply => 'تطبيق الفلاتر';
	@override String get today => 'اليوم';
	@override String get all => 'الكل';
	@override String get upcoming => 'القادمة';
	@override String get completed => 'المكتملة';
	@override String get highPriority => 'أولوية عالية';
	@override String get mediumPriority => 'أولوية متوسطة';
	@override String get lowPriority => 'أولوية منخفضة';
}

// Path: documents.actions
class _Translations$documents$actions$ar implements Translations$documents$actions$en {
	_Translations$documents$actions$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get add => 'إضافة';
	@override String get save => 'حفظ';
	@override String get saveDocument => 'حفظ المستند';
	@override String get saveChanges => 'حفظ التغييرات';
	@override String get saveRenewedDocument => 'حفظ المستند المجدد';
	@override String get cancel => 'إلغاء';
	@override String get close => 'إغلاق';
	@override String get delete => 'حذف';
	@override String get edit => 'تعديل';
	@override String get view => 'عرض';
	@override String get renew => 'تجديد';
	@override String get rename => 'إعادة التسمية';
	@override String get remove => 'إزالة';
	@override String get replace => 'استبدال';
	@override String get done => 'تم';
	@override String get manage => 'إدارة';
	@override String get retry => 'إعادة المحاولة';
	@override String get clearFilters => 'إلغاء عوامل التصفية';
	@override String get clearSearch => 'مسح البحث';
}

// Path: documents.storage
class _Translations$documents$storage$ar implements Translations$documents$storage$en {
	_Translations$documents$storage$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'تخزين المستندات';
	@override String get vaultTitle => 'خزانة المستندات';
	@override String get vaultDescription => 'مستنداتك المهمة في مكان واحد';
	@override String get offlineStatus => 'محفوظة محليًا · متاحة دون إنترنت';
	@override String get localStorage => 'التخزين المحلي';
	@override String get storedLocally => 'محفوظة محليًا على جهازك';
	@override String get offlineAccess => 'متاحة دون اتصال بالإنترنت';
	@override String get totalDocuments => 'إجمالي المستندات';
	@override String get storageUsed => 'المساحة المستخدمة';
	@override String get files => 'الملفات';
	@override String get bytes => 'بايت';
	@override String get kilobytes => 'ك.ب';
	@override String get megabytes => 'م.ب';
	@override String get gigabytes => 'ج.ب';
}

// Path: documents.search
class _Translations$documents$search$ar implements Translations$documents$search$en {
	_Translations$documents$search$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get hint => 'ابحث في المستندات...';
	@override String get description => 'ابحث بالعنوان أو التصنيف أو اسم الملف أو رقم المستند';
}

// Path: documents.filters
class _Translations$documents$filters$ar implements Translations$documents$filters$en {
	_Translations$documents$filters$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get all => 'الكل';
	@override String get valid => 'سارية';
	@override String get expiring => 'تنتهي قريبًا';
	@override String get expired => 'منتهية';
	@override String get noExpiry => 'دون انتهاء';
	@override String get allCategories => 'جميع التصنيفات';
	@override String get categories => 'التصنيفات';
}

// Path: documents.categories
class _Translations$documents$categories$ar implements Translations$documents$categories$en {
	_Translations$documents$categories$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get personal => 'شخصية';
	@override String get health => 'صحية';
	@override String get identity => 'الهوية';
	@override String get vehicle => 'المركبات';
	@override String get education => 'تعليمية';
	@override String get employment => 'وظيفية';
	@override String get financial => 'مالية';
	@override String get legal => 'قانونية';
	@override String get other => 'أخرى';
}

// Path: documents.categoryManagement
class _Translations$documents$categoryManagement$ar implements Translations$documents$categoryManagement$en {
	_Translations$documents$categoryManagement$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'إدارة التصنيفات';
	@override String get subtitle => 'نظّم تصنيفات مستنداتك';
	@override String get defaultCategories => 'التصنيفات الافتراضية';
	@override String get customCategories => 'التصنيفات المخصصة';
	@override String get addCategory => 'إضافة تصنيف';
	@override String get renameCategory => 'إعادة تسمية التصنيف';
	@override String get deleteCategory => 'حذف التصنيف';
	@override String get categoryName => 'اسم التصنيف';
	@override String get categoryNameHint => 'أدخل اسم التصنيف...';
	@override String get newCategoryName => 'اسم التصنيف الجديد';
	@override String get currentCategoryName => 'اسم التصنيف الحالي';
	@override String get noCustomCategories => 'لا توجد تصنيفات مخصصة';
	@override String get noCustomCategoriesDescription => 'أنشئ تصنيفاتك الخاصة لتنظيم مستنداتك.';
	@override String get defaultCategoryProtected => 'لا يمكن إعادة تسمية التصنيفات الافتراضية أو حذفها.';
	@override String documentCount({required Object count}) => 'عدد المستندات: ${count}';
	@override String get documentCountUnavailable => 'عدد المستندات غير متاح';
	@override String get renameDescription => 'سيتم تحديث جميع المستندات ضمن هذا التصنيف تلقائيًا.';
	@override String get deleteDescription => 'سيتم نقل مستندات التصنيفات المحذوفة إلى تصنيف أخرى.';
	@override String deleteConfirmation({required Object name}) => 'هل أنت متأكد من حذف التصنيف "${name}"؟';
	@override String moveDocuments({required Object count}) => 'عدد المستندات التي ستُنقل إلى تصنيف أخرى: ${count}';
	@override String get filesPreserved => 'لن يتم حذف مستنداتك أو ملفاتك.';
	@override String get categoryCreated => 'تم إنشاء التصنيف بنجاح.';
	@override String get categoryRenamed => 'تمت إعادة تسمية التصنيف بنجاح.';
	@override String get categoryDeleted => 'تم حذف التصنيف بنجاح.';
	@override String get loadError => 'تعذر تحميل التصنيفات.';
	@override String get createError => 'تعذر إنشاء التصنيف.';
	@override String get renameError => 'تعذر إكمال إعادة تسمية التصنيف.';
	@override String get deleteError => 'تعذر إكمال حذف التصنيف.';
	@override String get operationError => 'تعذر إكمال العملية. تحقق من التصنيفات والمستندات.';
	@override String get renameRetry => 'تحقق من مستنداتك وأعد المحاولة باستخدام اسم التصنيف نفسه.';
}

// Path: documents.expiry
class _Translations$documents$expiry$ar implements Translations$documents$expiry$en {
	_Translations$documents$expiry$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get issueDate => 'تاريخ الإصدار';
	@override String get expiryDate => 'تاريخ انتهاء الصلاحية';
	@override String get selectIssueDate => 'اختر تاريخ الإصدار';
	@override String get selectExpiryDate => 'اختر تاريخ انتهاء الصلاحية';
	@override String get hasExpiry => 'له تاريخ انتهاء صلاحية';
	@override String get hasExpiryDescription => 'تابع تاريخ انتهاء صلاحية هذا المستند';
	@override String get noExpiryDate => 'دون تاريخ انتهاء صلاحية';
	@override String get valid => 'ساري الصلاحية';
	@override String get expiringSoon => 'ينتهي قريبًا';
	@override String get expired => 'منتهي الصلاحية';
	@override String get expiresToday => 'تنتهي صلاحيته اليوم';
	@override String get expiresTomorrow => 'تنتهي صلاحيته غدًا';
	@override String expiresInDays({required Object days}) => 'الأيام المتبقية لانتهاء الصلاحية: ${days}';
	@override String get expiredYesterday => 'انتهت صلاحيته أمس';
	@override String expiredDaysAgo({required Object days}) => 'الأيام منذ انتهاء الصلاحية: ${days}';
	@override String get expiredDocumentAlert => 'لديك مستند منتهي الصلاحية';
	@override String expiredDocumentsAlert({required Object count}) => 'عدد المستندات منتهية الصلاحية: ${count}';
	@override String get alertDescription => 'راجع مستنداتك منتهية الصلاحية وقم بتجديدها.';
	@override String get viewExpired => 'عرض المستندات المنتهية';
	@override String get clearDate => 'إزالة التاريخ';
}

// Path: documents.reminders
class _Translations$documents$reminders$ar implements Translations$documents$reminders$en {
	_Translations$documents$reminders$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'تذكير بانتهاء الصلاحية';
	@override String get enable => 'تفعيل التذكير';
	@override String get description => 'فعّل التذكيرات بتاريخ انتهاء صلاحية هذا المستند.';
	@override String get enabled => 'التذكير مفعّل';
	@override String get disabled => 'التذكير غير مفعّل';
	@override String get notificationPending => 'تم حفظ إعداد التذكير. الإشعارات غير متاحة بعد.';
}

// Path: documents.filePicker
class _Translations$documents$filePicker$ar implements Translations$documents$filePicker$en {
	_Translations$documents$filePicker$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'ملف المستند';
	@override String get uploadFile => 'رفع مستند';
	@override String get browseFiles => 'تصفح الملفات';
	@override String get capturePhoto => 'التقاط صورة';
	@override String get replaceFile => 'استبدال الملف';
	@override String get removeFile => 'إزالة الملف';
	@override String get selectedFile => 'الملف المحدد';
	@override String get fileSelected => 'تم اختيار الملف بنجاح';
	@override String get supportedFormats => 'PDF, JPG, JPEG, PNG';
	@override String maximumSize({required Object size}) => 'الحد الأقصى لحجم الملف: ${size} م.ب';
	@override String get uploadDescription => 'اختر ملفًا أو التقط صورة';
	@override String get loading => 'جارٍ معالجة الملف...';
	@override String get existingFile => 'الملف الحالي';
	@override String get readOnlyFile => 'سيبقى الملف الأصلي دون تغيير.';
	@override String get fileType => 'نوع الملف';
	@override String get fileSize => 'حجم الملف';
}

// Path: documents.forms
class _Translations$documents$forms$ar implements Translations$documents$forms$en {
	_Translations$documents$forms$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get addSubtitle => 'نظّم مستنداتك المهمة وتابعها.';
	@override String get editSubtitle => 'حدّث معلومات مستندك.';
	@override String get renewSubtitle => 'أضف نسخة مجددة من مستندك.';
	@override String get documentDetails => 'تفاصيل المستند';
	@override String get expiryDetails => 'تفاصيل انتهاء الصلاحية';
	@override String get saving => 'جارٍ الحفظ...';
	@override String get updating => 'جارٍ التحديث...';
	@override String get processing => 'جارٍ المعالجة...';
}

// Path: documents.renewal
class _Translations$documents$renewal$ar implements Translations$documents$renewal$en {
	_Translations$documents$renewal$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'تجديد المستند';
	@override String get description => 'اختر كيفية التعامل مع المستند السابق.';
	@override String get previousDocument => 'المستند السابق';
	@override String get replacePrevious => 'استبدال المستند السابق';
	@override String get replaceDescription => 'إزالة المستند السابق بعد حفظ المستند المجدد.';
	@override String get keepBoth => 'الاحتفاظ بالمستندين';
	@override String get keepBothDescription => 'احتفظ بالمستند السابق واحفظ النسخة المجددة بشكل منفصل.';
	@override String get recommended => 'موصى به';
	@override String get safetyMessage => 'سيبقى المستند السابق متاحًا حتى يتم حفظ المستند المجدد بنجاح.';
	@override String get replaceBanner => 'سيتم إزالة المستند السابق بعد حفظ المستند الجديد.';
	@override String get keepBothBanner => 'سيتم الاحتفاظ بنسختي المستند.';
	@override String get renewedSaved => 'تم حفظ المستند المجدد بنجاح.';
	@override String get previousRemovalError => 'تم حفظ المستند المجدد، ولكن تعذر إكمال إزالة المستند السابق.';
	@override String get retryRemoval => 'إعادة محاولة الإزالة';
}

// Path: documents.emptyStates
class _Translations$documents$emptyStates$ar implements Translations$documents$emptyStates$en {
	_Translations$documents$emptyStates$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get noDocuments => 'لا توجد مستندات بعد';
	@override String get noDocumentsDescription => 'أضف مستندك الأول للبدء بتنظيم ملفاتك المهمة.';
	@override String get noMatchingDocuments => 'لا توجد مستندات مطابقة';
	@override String get noMatchingDescription => 'جرّب تغيير البحث أو عوامل التصفية.';
}

// Path: documents.dialogs
class _Translations$documents$dialogs$ar implements Translations$documents$dialogs$en {
	_Translations$documents$dialogs$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get deleteTitle => 'حذف المستند؟';
	@override String deleteMessage({required Object title}) => 'هل أنت متأكد من حذف المستند "${title}"؟';
	@override String get irreversibleAction => 'لا يمكن التراجع عن هذا الإجراء.';
}

// Path: documents.validation
class _Translations$documents$validation$ar implements Translations$documents$validation$en {
	_Translations$documents$validation$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get titleRequired => 'يرجى إدخال عنوان المستند.';
	@override String get categoryRequired => 'يرجى اختيار تصنيف.';
	@override String get categoryNameRequired => 'يرجى إدخال اسم التصنيف.';
	@override String get categoryNameConflict => 'اسم التصنيف محجوز أو موجود بالفعل.';
	@override String get categoryNameUnchanged => 'يرجى إدخال اسم تصنيف مختلف.';
	@override String get categoryNotFound => 'التصنيف غير موجود.';
	@override String get fileRequired => 'يرجى اختيار ملف المستند.';
	@override String get expiryDateRequired => 'يرجى اختيار تاريخ انتهاء الصلاحية.';
	@override String get invalidExpiryDate => 'لا يمكن أن يسبق تاريخ انتهاء الصلاحية تاريخ الإصدار.';
	@override String get invalidIssueDate => 'لا يمكن أن يكون تاريخ الإصدار في المستقبل.';
	@override String get unsupportedFileType => 'صيغة الملف غير مدعومة.';
	@override String get fileTooLarge => 'يتجاوز حجم الملف الحد الأقصى المسموح به.';
	@override String get emptyFile => 'الملف المحدد فارغ.';
}

// Path: documents.messages
class _Translations$documents$messages$ar implements Translations$documents$messages$en {
	_Translations$documents$messages$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get saved => 'تم حفظ المستند بنجاح.';
	@override String get updated => 'تم تحديث المستند بنجاح.';
	@override String get deleted => 'تم حذف المستند بنجاح.';
	@override String get renewed => 'تم حفظ المستند المجدد بنجاح.';
}

// Path: documents.errors
class _Translations$documents$errors$ar implements Translations$documents$errors$en {
	_Translations$documents$errors$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get loadError => 'تعذر تحميل المستندات';
	@override String get loadErrorDescription => 'يرجى محاولة إعادة فتح صفحة المستندات.';
	@override String get saveError => 'تعذر حفظ المستند. يرجى المحاولة مرة أخرى.';
	@override String get updateError => 'تعذر تحديث المستند. يرجى المحاولة مرة أخرى.';
	@override String get deleteError => 'تعذر إكمال الحذف. تحقق من قائمة المستندات.';
	@override String get openError => 'تعذر فتح المستند.';
	@override String get filePickError => 'تعذر اختيار الملف.';
	@override String get cameraError => 'تعذر التقاط الصورة.';
	@override String get fileAccessError => 'تعذر الوصول إلى الملف المحدد.';
	@override String get fileRemoveError => 'تعذر إزالة الملف المحدد.';
	@override String get cleanupError => 'تعذر تنظيف الملفات المؤقتة. يرجى المحاولة مرة أخرى.';
	@override String get saveUncertain => 'تعذر التأكد من حفظ المستند. أغلق هذه النافذة وتحقق من قائمة المستندات.';
	@override String get updateUncertain => 'تعذر التأكد من تحديث المستند. يرجى التحقق من قائمة المستندات.';
	@override String get generalError => 'حدث خطأ ما. يرجى المحاولة مرة أخرى.';
}

// Path: notifications.growth
class _Translations$notifications$growth$ar implements Translations$notifications$growth$en {
	_Translations$notifications$growth$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get channelName => 'تذكيرات التطوّر';
	@override String get habit => 'حان وقت تسجيل عادتك.';
	@override String goal({required Object done, required Object target}) => 'تقدّم الهدف: أُنجز ${done} من أصل ${target}.';
	@override String skill({required Object done, required Object target}) => 'تقدّم التدريب: أُنجزت ${done} من أصل ${target} جلسة.';
}

// Path: notifications.tasks
class _Translations$notifications$tasks$ar implements Translations$notifications$tasks$en {
	_Translations$notifications$tasks$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get channelName => 'تذكيرات المهام';
	@override String get endOfDay => 'لا تزال هذه المهمة على قائمة اليوم. أنجزها الليلة أو انقلها إلى يوم آخر.';
	@override String get dateOnly => 'هذه المهمة على قائمة اليوم. اختر وقتًا يناسبك لإنجازها.';
	@override String beforeDue({required Object time}) => 'بقيت 15 دقيقة. موعد هذه المهمة الساعة ${time}.';
	@override String dueNow({required Object time}) => 'الساعة الآن ${time}. حان موعد هذه المهمة.';
}

// Path: notifications.documents
class _Translations$notifications$documents$ar implements Translations$notifications$documents$en {
	_Translations$notifications$documents$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get channelName => 'تذكيرات المستندات';
	@override String expiry({required Object expiry}) => 'تنتهي الصلاحية في ${expiry}. أمامك شهر لتجديد الوثيقة أو استبدالها.';
	@override String passportSixMonths({required Object expiry}) => 'تنتهي الصلاحية في ${expiry} · تبقّى ٦ أشهر. هل تخطط للسفر؟ تحقّق من صلاحية جوازك قبل الحجز.';
	@override String passportFiveMonths({required Object expiry}) => 'تنتهي الصلاحية في ${expiry} · تبقّى ٥ أشهر. تحقّق من الوثائق المطلوبة لتجديد جوازك.';
	@override String passportFourMonths({required Object expiry}) => 'تنتهي الصلاحية في ${expiry} · تبقّى ٤ أشهر. خصّص بعض الوقت لبدء إجراءات التجديد.';
	@override String passportThreeMonths({required Object expiry}) => 'تنتهي الصلاحية في ${expiry} · تبقّى ٣ أشهر. إذا كنت بحاجة إلى موعد، فهذا وقت مناسب لحجزه.';
	@override String passportTwoMonths({required Object expiry}) => 'تنتهي الصلاحية في ${expiry} · تبقّى شهران. قدّم طلب التجديد أو تابع حالته إذا كنت قد قدّمته.';
	@override String passportOneMonth({required Object expiry}) => 'تنتهي الصلاحية في ${expiry} · تبقّى شهر واحد. إذا لم تجدّد جوازك بعد، اجعل التجديد أولوية.';
}

/// The flat map containing all translations for locale <ar>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsAr {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'home.readyForToday' => 'هل أنت مستعد لليوم؟',
			'home.goodMorning' => 'صباح الخير',
			'home.goodAfternoon' => 'طاب مساؤك',
			'home.goodEvening' => 'مساء الخير',
			'home.todayTasks' => 'مهام اليوم',
			'home.dailyProgress' => 'التقدم اليومي',
			'home.progressDescription' => ({required Object completed, required Object total}) => 'تم إكمال ${completed} من أصل ${total} مهام',
			'home.viewAll' => 'عرض الكل',
			'home.noTodayTasks' => 'لا توجد مهام اليوم',
			'home.noTodayTasksDescription' => 'أضف مهمة للبدء بتنظيم يومك.',
			'home.quickActions.task' => 'مهمة',
			'home.quickActions.goal' => 'هدف',
			'home.quickActions.document' => 'مستند',
			'navigation.home' => 'الرئيسية',
			'navigation.tasks' => 'المهام',
			'navigation.growth' => 'التطور',
			'navigation.documents' => 'المستندات',
			'theme.light' => 'فاتح',
			'theme.dark' => 'داكن',
			'theme.system' => 'النظام',
			'theme.changeTheme' => 'تغيير المظهر',
			'language.changeLanguage' => 'تغيير اللغة',
			'growth.reminder' => 'التذكير',
			'growth.reminderOff' => 'متوقف',
			'growth.removeReminder' => 'إيقاف التذكير',
			'growth.logProgress' => 'تسجيل تقدّم',
			'growth.logPractice' => 'تسجيل جلسة تدريب',
			'growth.undoProgress' => 'التراجع عن إدخال يدوي واحد',
			'growth.milestones' => 'مراحل الهدف',
			'growth.linkedTasks' => 'المهام المرتبطة',
			'growth.linkTasksHint' => 'تضيف كل مهمة مرتبطة مكتملة وحدة واحدة إلى تقدّمك.',
			'growth.noTasksToLink' => 'أنشئ مهمة في صفحة المهام لربطها هنا.',
			'growth.taskComplete' => 'مكتملة',
			'growth.taskPending' => 'قيد الانتظار',
			'growth.archivedTask' => 'مهمة مكتملة مؤرشفة',
			'growth.unavailableTask' => 'مهمة غير متاحة',
			'growth.linkedTaskCount' => ({required Object done, required Object total}) => 'اكتملت ${done} من أصل ${total} من المهام المرتبطة',
			'growth.weeklyCheckIns' => ({required Object done, required Object total}) => 'اكتمل ${done} من أصل ${total} من تسجيلات العادات المجدولة هذا الأسبوع',
			'growth.retryLinkedTasks' => 'إعادة محاولة تحميل المهام المرتبطة',
			'growth.streak' => ({required Object days}) => 'سلسلة الاستمرار: ${days} يوم',
			'growth.weeklyCompletion' => ({required Object percent}) => 'الإنجاز الأسبوعي: ${percent}',
			'growth.streakHint' => 'عدد الأيام المتتالية التي أُنجزت فيها كل العادات المجدولة.',
			'growth.weeklyRhythm' => 'الإيقاع الأسبوعي',
			'growth.consistencyScore' => 'درجة المواظبة',
			'growth.consistencyHint' => 'متوسط الإنجاز اليومي في الأيام المجدولة حتى الآن هذا الأسبوع.',
			'growth.consistencyIndex' => ({required Object percent}) => 'المتوسط: ${percent}',
			'growth.dayProgress' => ({required Object day, required Object done, required Object total}) => '${day}: أُنجز ${done} من ${total}',
			'growth.noScheduledHabits' => ({required Object day}) => '${day}: لا عادات مجدولة',
			'growth.futureDay' => ({required Object day}) => '${day}: قادم',
			'growth.todayHabits' => 'عادات اليوم',
			'growth.allHabits' => 'كل العادات',
			'growth.addHabit' => 'عادة جديدة',
			'growth.editHabit' => 'تعديل العادة',
			'growth.reorder' => 'إعادة الترتيب',
			'growth.finishReorder' => 'تم',
			'growth.emptyHabits' => 'أضف عادة لتبدأ بتتبّع أسبوعك.',
			'growth.noHabitsToday' => 'لا عادات مجدولة اليوم.',
			'growth.daily' => 'يوميًا',
			'growth.weekdays' => 'من الاثنين إلى الجمعة',
			'growth.schedule' => 'الجدول',
			'growth.habitStreak' => ({required Object days}) => 'الاستمرار: ${days} يوم',
			'growth.goals' => 'الأهداف الرئيسية',
			'growth.newGoal' => 'هدف جديد',
			'growth.editGoal' => 'تعديل الهدف',
			'growth.emptyGoals' => 'أضف هدفًا لتتبُّع تقدّمك.',
			'growth.skills' => 'تطوير المهارات',
			'growth.newSkill' => 'مهارة جديدة',
			'growth.editSkill' => 'تعديل المهارة',
			'growth.emptySkills' => 'أضف مهارة لتتبُّع تدريبك.',
			'growth.goalProgress' => ({required Object done, required Object target}) => '${done} من ${target}',
			'growth.skillProgress' => ({required Object done, required Object target}) => 'جلسات التدريب: ${done} من ${target}',
			'growth.percentComplete' => ({required Object percent}) => 'الإنجاز: ${percent}',
			'growth.target' => 'العدد المستهدف',
			'growth.completed' => 'العدد المُنجز',
			'growth.targetSessions' => 'جلسات التدريب المستهدفة',
			'growth.completedSessions' => 'جلسات التدريب المُنجزة',
			'growth.name' => 'الاسم',
			'growth.nameRequired' => 'أدخل اسمًا.',
			'growth.targetRequired' => 'أدخل عددًا صحيحًا أكبر من صفر.',
			'growth.completedInvalid' => 'أدخل عددًا صحيحًا من صفر إلى العدد المستهدف.',
			'growth.save' => 'حفظ',
			'growth.cancel' => 'إلغاء',
			'growth.edit' => 'تعديل',
			'growth.delete' => 'حذف',
			'growth.deleteTitle' => 'هل تريد حذف هذا العنصر؟',
			'growth.deleteMessage' => ({required Object name}) => 'ستتم إزالة «${name}».',
			'growth.loadFailed' => 'تعذّر تحميل بيانات التطوّر.',
			'growth.reminderItemMissing' => 'لم يعد عنصر التطوّر هذا موجودًا.',
			'growth.saveFailed' => 'تعذّر حفظ التغيير.',
			'growth.retry' => 'إعادة المحاولة',
			'growth.quote' => 'الخطوات الصغيرة المتكررة تبني عادات تدوم.',
			'tasks.addTask' => 'إضافة مهمة',
			'tasks.addNewTask' => 'إضافة مهمة جديدة',
			'tasks.taskTitle' => 'عنوان المهمة',
			'tasks.taskTitleHint' => 'أدخل عنوان المهمة...',
			'tasks.taskTitleRequired' => 'يرجى إدخال عنوان المهمة',
			'tasks.searchHint' => 'ابحث عن المهام بالعنوان أو الوسم...',
			'tasks.myTasks' => 'مهامي',
			'tasks.taskSaved' => ({required Object title}) => 'تم حفظ المهمة "${title}" بنجاح!',
			'tasks.taskSaveError' => 'تعذر حفظ المهمة. حاول مرة أخرى.',
			'tasks.taskUpdateError' => 'تعذر تحديث المهمة. حاول مرة أخرى.',
			'tasks.priority' => 'الأولوية',
			'tasks.noTasks' => 'لا توجد مهام',
			'tasks.noTasksDescription' => 'أضف مهمة للبدء.',
			'tasks.noMatchingTasks' => 'لا توجد مهام مطابقة',
			'tasks.noMatchingTasksDescription' => 'جرّب تغيير عوامل التصفية أو البحث.',
			'tasks.taskLoadError' => 'تعذر تحميل المهام. حاول مرة أخرى.',
			'tasks.reminderTaskMissing' => 'لم تعد هذه المهمة موجودة.',
			'tasks.retry' => 'إعادة المحاولة',
			'tasks.pastDateError' => 'لا يمكن أن يكون تاريخ الاستحقاق في الماضي.',
			'tasks.priorities.low' => 'منخفضة',
			'tasks.priorities.medium' => 'متوسطة',
			'tasks.priorities.high' => 'عالية',
			'tasks.category' => 'الفئة / الوسوم',
			'tasks.addCategory' => 'إضافة فئة',
			'tasks.categoryNameRequired' => 'يرجى إدخال اسم الفئة',
			'tasks.addCategoryAction' => 'إضافة',
			'tasks.categoryNameConflict' => 'اسم الفئة محجوز أو موجود بالفعل',
			'tasks.categoryCreateError' => 'تعذر إضافة الفئة',
			'tasks.categories.work' => 'العمل',
			'tasks.categories.study' => 'الدراسة',
			'tasks.categories.health' => 'الصحة',
			'tasks.categories.personal' => 'شخصي',
			'tasks.categories.other' => 'أخرى',
			'tasks.dueDate' => 'تاريخ الاستحقاق',
			'tasks.dueTime' => 'وقت الاستحقاق',
			'tasks.taskDescription' => 'وصف المهمة',
			'tasks.taskDescriptionHint' => 'أدخل وصف المهمة (اختياري)',
			'tasks.editTask' => 'تعديل المهمة',
			'tasks.saveChanges' => 'حفظ التغييرات',
			'tasks.deleteTask' => 'حذف المهمة',
			'tasks.deleteConfirmationTitle' => 'حذف المهمة؟',
			'tasks.deleteConfirmationMessage' => 'هل أنت متأكد من حذف هذه المهمة؟ لا يمكن التراجع عن هذا الإجراء.',
			'tasks.cancel' => 'إلغاء',
			'tasks.delete' => 'حذف',
			'tasks.taskUpdated' => ({required Object title}) => 'تم تحديث المهمة "${title}" بنجاح!',
			'tasks.taskDeleted' => ({required Object title}) => 'تم حذف المهمة "${title}" بنجاح!',
			'tasks.taskDeleteError' => 'تعذر حذف المهمة. يرجى المحاولة مرة أخرى.',
			'tasks.noDueTime' => 'لم يتم تحديد وقت',
			'tasks.clearDueTime' => 'إزالة الوقت',
			'tasks.optional' => 'اختياري',
			'tasks.localReminder' => 'تذكير محلي دون إنترنت',
			'tasks.reminderDescription' => 'إشعار قبل 15 دقيقة',
			'tasks.saveTask' => 'حفظ المهمة',
			'tasks.close' => 'إغلاق',
			'tasks.overdue' => 'متأخرة',
			'tasks.daysOverdue' => ({required Object days}) => 'عدد أيام التأخير: ${days}',
			'tasks.justOverdue' => 'متأخرة للتو',
			'tasks.oneMinuteOverdue' => 'متأخرة دقيقة واحدة',
			'tasks.minutesOverdue' => ({required Object minutes}) => 'مدة التأخير بالدقائق: ${minutes}',
			'tasks.oneHourOverdue' => 'متأخرة ساعة واحدة',
			'tasks.hoursOverdue' => ({required Object hours}) => 'مدة التأخير بالساعات: ${hours}',
			'tasks.oneDayOverdue' => 'متأخرة يومًا واحدًا',
			'tasks.filters.title' => 'عوامل التصفية',
			'tasks.filters.dueDateRange' => 'نطاق تاريخ الاستحقاق',
			'tasks.filters.selectDateRange' => 'اختر نطاقًا زمنيًا',
			'tasks.filters.dateRangeValue' => ({required Object start, required Object end}) => '${start} إلى ${end}',
			'tasks.filters.clearDateRange' => 'مسح النطاق الزمني',
			'tasks.filters.reset' => 'إعادة ضبط',
			'tasks.filters.apply' => 'تطبيق الفلاتر',
			'tasks.filters.today' => 'اليوم',
			'tasks.filters.all' => 'الكل',
			'tasks.filters.upcoming' => 'القادمة',
			'tasks.filters.completed' => 'المكتملة',
			'tasks.filters.highPriority' => 'أولوية عالية',
			'tasks.filters.mediumPriority' => 'أولوية متوسطة',
			'tasks.filters.lowPriority' => 'أولوية منخفضة',
			'documents.title' => 'المستندات',
			'documents.myDocuments' => 'مستنداتي',
			'documents.documentCount' => ({required Object count, required Object total}) => '${count} من أصل ${total}',
			'documents.addDocument' => 'إضافة مستند',
			'documents.addNewDocument' => 'إضافة مستند جديد',
			'documents.editDocument' => 'تعديل المستند',
			'documents.deleteDocument' => 'حذف المستند',
			'documents.renewDocument' => 'تجديد المستند',
			'documents.viewDocument' => 'عرض المستند',
			'documents.documentTitle' => 'عنوان المستند',
			'documents.documentTitleHint' => 'أدخل عنوان المستند...',
			'documents.documentNumber' => 'رقم المستند',
			'documents.documentNumberHint' => 'أدخل رقم المستند (اختياري)',
			'documents.category' => 'التصنيف',
			'documents.optional' => 'اختياري',
			'documents.actions.add' => 'إضافة',
			'documents.actions.save' => 'حفظ',
			'documents.actions.saveDocument' => 'حفظ المستند',
			'documents.actions.saveChanges' => 'حفظ التغييرات',
			'documents.actions.saveRenewedDocument' => 'حفظ المستند المجدد',
			'documents.actions.cancel' => 'إلغاء',
			'documents.actions.close' => 'إغلاق',
			'documents.actions.delete' => 'حذف',
			'documents.actions.edit' => 'تعديل',
			'documents.actions.view' => 'عرض',
			'documents.actions.renew' => 'تجديد',
			'documents.actions.rename' => 'إعادة التسمية',
			'documents.actions.remove' => 'إزالة',
			'documents.actions.replace' => 'استبدال',
			'documents.actions.done' => 'تم',
			'documents.actions.manage' => 'إدارة',
			'documents.actions.retry' => 'إعادة المحاولة',
			'documents.actions.clearFilters' => 'إلغاء عوامل التصفية',
			'documents.actions.clearSearch' => 'مسح البحث',
			'documents.storage.title' => 'تخزين المستندات',
			'documents.storage.vaultTitle' => 'خزانة المستندات',
			'documents.storage.vaultDescription' => 'مستنداتك المهمة في مكان واحد',
			'documents.storage.offlineStatus' => 'محفوظة محليًا · متاحة دون إنترنت',
			'documents.storage.localStorage' => 'التخزين المحلي',
			'documents.storage.storedLocally' => 'محفوظة محليًا على جهازك',
			'documents.storage.offlineAccess' => 'متاحة دون اتصال بالإنترنت',
			'documents.storage.totalDocuments' => 'إجمالي المستندات',
			'documents.storage.storageUsed' => 'المساحة المستخدمة',
			'documents.storage.files' => 'الملفات',
			'documents.storage.bytes' => 'بايت',
			'documents.storage.kilobytes' => 'ك.ب',
			'documents.storage.megabytes' => 'م.ب',
			'documents.storage.gigabytes' => 'ج.ب',
			'documents.search.hint' => 'ابحث في المستندات...',
			'documents.search.description' => 'ابحث بالعنوان أو التصنيف أو اسم الملف أو رقم المستند',
			'documents.filters.all' => 'الكل',
			'documents.filters.valid' => 'سارية',
			'documents.filters.expiring' => 'تنتهي قريبًا',
			'documents.filters.expired' => 'منتهية',
			'documents.filters.noExpiry' => 'دون انتهاء',
			'documents.filters.allCategories' => 'جميع التصنيفات',
			'documents.filters.categories' => 'التصنيفات',
			'documents.categories.personal' => 'شخصية',
			'documents.categories.health' => 'صحية',
			'documents.categories.identity' => 'الهوية',
			'documents.categories.vehicle' => 'المركبات',
			'documents.categories.education' => 'تعليمية',
			'documents.categories.employment' => 'وظيفية',
			'documents.categories.financial' => 'مالية',
			'documents.categories.legal' => 'قانونية',
			'documents.categories.other' => 'أخرى',
			'documents.categoryManagement.title' => 'إدارة التصنيفات',
			'documents.categoryManagement.subtitle' => 'نظّم تصنيفات مستنداتك',
			'documents.categoryManagement.defaultCategories' => 'التصنيفات الافتراضية',
			'documents.categoryManagement.customCategories' => 'التصنيفات المخصصة',
			'documents.categoryManagement.addCategory' => 'إضافة تصنيف',
			'documents.categoryManagement.renameCategory' => 'إعادة تسمية التصنيف',
			'documents.categoryManagement.deleteCategory' => 'حذف التصنيف',
			'documents.categoryManagement.categoryName' => 'اسم التصنيف',
			'documents.categoryManagement.categoryNameHint' => 'أدخل اسم التصنيف...',
			'documents.categoryManagement.newCategoryName' => 'اسم التصنيف الجديد',
			'documents.categoryManagement.currentCategoryName' => 'اسم التصنيف الحالي',
			'documents.categoryManagement.noCustomCategories' => 'لا توجد تصنيفات مخصصة',
			'documents.categoryManagement.noCustomCategoriesDescription' => 'أنشئ تصنيفاتك الخاصة لتنظيم مستنداتك.',
			'documents.categoryManagement.defaultCategoryProtected' => 'لا يمكن إعادة تسمية التصنيفات الافتراضية أو حذفها.',
			'documents.categoryManagement.documentCount' => ({required Object count}) => 'عدد المستندات: ${count}',
			'documents.categoryManagement.documentCountUnavailable' => 'عدد المستندات غير متاح',
			'documents.categoryManagement.renameDescription' => 'سيتم تحديث جميع المستندات ضمن هذا التصنيف تلقائيًا.',
			'documents.categoryManagement.deleteDescription' => 'سيتم نقل مستندات التصنيفات المحذوفة إلى تصنيف أخرى.',
			'documents.categoryManagement.deleteConfirmation' => ({required Object name}) => 'هل أنت متأكد من حذف التصنيف "${name}"؟',
			'documents.categoryManagement.moveDocuments' => ({required Object count}) => 'عدد المستندات التي ستُنقل إلى تصنيف أخرى: ${count}',
			'documents.categoryManagement.filesPreserved' => 'لن يتم حذف مستنداتك أو ملفاتك.',
			'documents.categoryManagement.categoryCreated' => 'تم إنشاء التصنيف بنجاح.',
			'documents.categoryManagement.categoryRenamed' => 'تمت إعادة تسمية التصنيف بنجاح.',
			'documents.categoryManagement.categoryDeleted' => 'تم حذف التصنيف بنجاح.',
			'documents.categoryManagement.loadError' => 'تعذر تحميل التصنيفات.',
			'documents.categoryManagement.createError' => 'تعذر إنشاء التصنيف.',
			'documents.categoryManagement.renameError' => 'تعذر إكمال إعادة تسمية التصنيف.',
			'documents.categoryManagement.deleteError' => 'تعذر إكمال حذف التصنيف.',
			'documents.categoryManagement.operationError' => 'تعذر إكمال العملية. تحقق من التصنيفات والمستندات.',
			'documents.categoryManagement.renameRetry' => 'تحقق من مستنداتك وأعد المحاولة باستخدام اسم التصنيف نفسه.',
			'documents.expiry.issueDate' => 'تاريخ الإصدار',
			'documents.expiry.expiryDate' => 'تاريخ انتهاء الصلاحية',
			'documents.expiry.selectIssueDate' => 'اختر تاريخ الإصدار',
			'documents.expiry.selectExpiryDate' => 'اختر تاريخ انتهاء الصلاحية',
			'documents.expiry.hasExpiry' => 'له تاريخ انتهاء صلاحية',
			'documents.expiry.hasExpiryDescription' => 'تابع تاريخ انتهاء صلاحية هذا المستند',
			'documents.expiry.noExpiryDate' => 'دون تاريخ انتهاء صلاحية',
			'documents.expiry.valid' => 'ساري الصلاحية',
			'documents.expiry.expiringSoon' => 'ينتهي قريبًا',
			'documents.expiry.expired' => 'منتهي الصلاحية',
			'documents.expiry.expiresToday' => 'تنتهي صلاحيته اليوم',
			'documents.expiry.expiresTomorrow' => 'تنتهي صلاحيته غدًا',
			'documents.expiry.expiresInDays' => ({required Object days}) => 'الأيام المتبقية لانتهاء الصلاحية: ${days}',
			'documents.expiry.expiredYesterday' => 'انتهت صلاحيته أمس',
			'documents.expiry.expiredDaysAgo' => ({required Object days}) => 'الأيام منذ انتهاء الصلاحية: ${days}',
			'documents.expiry.expiredDocumentAlert' => 'لديك مستند منتهي الصلاحية',
			'documents.expiry.expiredDocumentsAlert' => ({required Object count}) => 'عدد المستندات منتهية الصلاحية: ${count}',
			'documents.expiry.alertDescription' => 'راجع مستنداتك منتهية الصلاحية وقم بتجديدها.',
			'documents.expiry.viewExpired' => 'عرض المستندات المنتهية',
			'documents.expiry.clearDate' => 'إزالة التاريخ',
			'documents.reminders.title' => 'تذكير بانتهاء الصلاحية',
			'documents.reminders.enable' => 'تفعيل التذكير',
			'documents.reminders.description' => 'فعّل التذكيرات بتاريخ انتهاء صلاحية هذا المستند.',
			'documents.reminders.enabled' => 'التذكير مفعّل',
			'documents.reminders.disabled' => 'التذكير غير مفعّل',
			'documents.reminders.notificationPending' => 'تم حفظ إعداد التذكير. الإشعارات غير متاحة بعد.',
			'documents.filePicker.title' => 'ملف المستند',
			'documents.filePicker.uploadFile' => 'رفع مستند',
			'documents.filePicker.browseFiles' => 'تصفح الملفات',
			'documents.filePicker.capturePhoto' => 'التقاط صورة',
			'documents.filePicker.replaceFile' => 'استبدال الملف',
			'documents.filePicker.removeFile' => 'إزالة الملف',
			'documents.filePicker.selectedFile' => 'الملف المحدد',
			'documents.filePicker.fileSelected' => 'تم اختيار الملف بنجاح',
			'documents.filePicker.supportedFormats' => 'PDF, JPG, JPEG, PNG',
			'documents.filePicker.maximumSize' => ({required Object size}) => 'الحد الأقصى لحجم الملف: ${size} م.ب',
			'documents.filePicker.uploadDescription' => 'اختر ملفًا أو التقط صورة',
			'documents.filePicker.loading' => 'جارٍ معالجة الملف...',
			'documents.filePicker.existingFile' => 'الملف الحالي',
			'documents.filePicker.readOnlyFile' => 'سيبقى الملف الأصلي دون تغيير.',
			'documents.filePicker.fileType' => 'نوع الملف',
			'documents.filePicker.fileSize' => 'حجم الملف',
			'documents.forms.addSubtitle' => 'نظّم مستنداتك المهمة وتابعها.',
			'documents.forms.editSubtitle' => 'حدّث معلومات مستندك.',
			'documents.forms.renewSubtitle' => 'أضف نسخة مجددة من مستندك.',
			'documents.forms.documentDetails' => 'تفاصيل المستند',
			'documents.forms.expiryDetails' => 'تفاصيل انتهاء الصلاحية',
			'documents.forms.saving' => 'جارٍ الحفظ...',
			'documents.forms.updating' => 'جارٍ التحديث...',
			'documents.forms.processing' => 'جارٍ المعالجة...',
			'documents.renewal.title' => 'تجديد المستند',
			'documents.renewal.description' => 'اختر كيفية التعامل مع المستند السابق.',
			'documents.renewal.previousDocument' => 'المستند السابق',
			'documents.renewal.replacePrevious' => 'استبدال المستند السابق',
			'documents.renewal.replaceDescription' => 'إزالة المستند السابق بعد حفظ المستند المجدد.',
			'documents.renewal.keepBoth' => 'الاحتفاظ بالمستندين',
			'documents.renewal.keepBothDescription' => 'احتفظ بالمستند السابق واحفظ النسخة المجددة بشكل منفصل.',
			'documents.renewal.recommended' => 'موصى به',
			'documents.renewal.safetyMessage' => 'سيبقى المستند السابق متاحًا حتى يتم حفظ المستند المجدد بنجاح.',
			'documents.renewal.replaceBanner' => 'سيتم إزالة المستند السابق بعد حفظ المستند الجديد.',
			'documents.renewal.keepBothBanner' => 'سيتم الاحتفاظ بنسختي المستند.',
			'documents.renewal.renewedSaved' => 'تم حفظ المستند المجدد بنجاح.',
			'documents.renewal.previousRemovalError' => 'تم حفظ المستند المجدد، ولكن تعذر إكمال إزالة المستند السابق.',
			'documents.renewal.retryRemoval' => 'إعادة محاولة الإزالة',
			'documents.emptyStates.noDocuments' => 'لا توجد مستندات بعد',
			'documents.emptyStates.noDocumentsDescription' => 'أضف مستندك الأول للبدء بتنظيم ملفاتك المهمة.',
			'documents.emptyStates.noMatchingDocuments' => 'لا توجد مستندات مطابقة',
			'documents.emptyStates.noMatchingDescription' => 'جرّب تغيير البحث أو عوامل التصفية.',
			'documents.dialogs.deleteTitle' => 'حذف المستند؟',
			'documents.dialogs.deleteMessage' => ({required Object title}) => 'هل أنت متأكد من حذف المستند "${title}"؟',
			'documents.dialogs.irreversibleAction' => 'لا يمكن التراجع عن هذا الإجراء.',
			'documents.validation.titleRequired' => 'يرجى إدخال عنوان المستند.',
			'documents.validation.categoryRequired' => 'يرجى اختيار تصنيف.',
			'documents.validation.categoryNameRequired' => 'يرجى إدخال اسم التصنيف.',
			'documents.validation.categoryNameConflict' => 'اسم التصنيف محجوز أو موجود بالفعل.',
			'documents.validation.categoryNameUnchanged' => 'يرجى إدخال اسم تصنيف مختلف.',
			'documents.validation.categoryNotFound' => 'التصنيف غير موجود.',
			'documents.validation.fileRequired' => 'يرجى اختيار ملف المستند.',
			'documents.validation.expiryDateRequired' => 'يرجى اختيار تاريخ انتهاء الصلاحية.',
			'documents.validation.invalidExpiryDate' => 'لا يمكن أن يسبق تاريخ انتهاء الصلاحية تاريخ الإصدار.',
			'documents.validation.invalidIssueDate' => 'لا يمكن أن يكون تاريخ الإصدار في المستقبل.',
			'documents.validation.unsupportedFileType' => 'صيغة الملف غير مدعومة.',
			'documents.validation.fileTooLarge' => 'يتجاوز حجم الملف الحد الأقصى المسموح به.',
			'documents.validation.emptyFile' => 'الملف المحدد فارغ.',
			'documents.messages.saved' => 'تم حفظ المستند بنجاح.',
			'documents.messages.updated' => 'تم تحديث المستند بنجاح.',
			'documents.messages.deleted' => 'تم حذف المستند بنجاح.',
			'documents.messages.renewed' => 'تم حفظ المستند المجدد بنجاح.',
			'documents.errors.loadError' => 'تعذر تحميل المستندات',
			'documents.errors.loadErrorDescription' => 'يرجى محاولة إعادة فتح صفحة المستندات.',
			'documents.errors.saveError' => 'تعذر حفظ المستند. يرجى المحاولة مرة أخرى.',
			'documents.errors.updateError' => 'تعذر تحديث المستند. يرجى المحاولة مرة أخرى.',
			'documents.errors.deleteError' => 'تعذر إكمال الحذف. تحقق من قائمة المستندات.',
			'documents.errors.openError' => 'تعذر فتح المستند.',
			'documents.errors.filePickError' => 'تعذر اختيار الملف.',
			'documents.errors.cameraError' => 'تعذر التقاط الصورة.',
			'documents.errors.fileAccessError' => 'تعذر الوصول إلى الملف المحدد.',
			'documents.errors.fileRemoveError' => 'تعذر إزالة الملف المحدد.',
			'documents.errors.cleanupError' => 'تعذر تنظيف الملفات المؤقتة. يرجى المحاولة مرة أخرى.',
			'documents.errors.saveUncertain' => 'تعذر التأكد من حفظ المستند. أغلق هذه النافذة وتحقق من قائمة المستندات.',
			'documents.errors.updateUncertain' => 'تعذر التأكد من تحديث المستند. يرجى التحقق من قائمة المستندات.',
			'documents.errors.generalError' => 'حدث خطأ ما. يرجى المحاولة مرة أخرى.',
			'notifications.growth.channelName' => 'تذكيرات التطوّر',
			'notifications.growth.habit' => 'حان وقت تسجيل عادتك.',
			'notifications.growth.goal' => ({required Object done, required Object target}) => 'تقدّم الهدف: أُنجز ${done} من أصل ${target}.',
			'notifications.growth.skill' => ({required Object done, required Object target}) => 'تقدّم التدريب: أُنجزت ${done} من أصل ${target} جلسة.',
			'notifications.passportNamePattern' => 'جواز(?:ات)?\\s+(?:ال)?سفر',
			'notifications.tasks.channelName' => 'تذكيرات المهام',
			'notifications.tasks.endOfDay' => 'لا تزال هذه المهمة على قائمة اليوم. أنجزها الليلة أو انقلها إلى يوم آخر.',
			'notifications.tasks.dateOnly' => 'هذه المهمة على قائمة اليوم. اختر وقتًا يناسبك لإنجازها.',
			'notifications.tasks.beforeDue' => ({required Object time}) => 'بقيت 15 دقيقة. موعد هذه المهمة الساعة ${time}.',
			'notifications.tasks.dueNow' => ({required Object time}) => 'الساعة الآن ${time}. حان موعد هذه المهمة.',
			'notifications.documents.channelName' => 'تذكيرات المستندات',
			'notifications.documents.expiry' => ({required Object expiry}) => 'تنتهي الصلاحية في ${expiry}. أمامك شهر لتجديد الوثيقة أو استبدالها.',
			'notifications.documents.passportSixMonths' => ({required Object expiry}) => 'تنتهي الصلاحية في ${expiry} · تبقّى ٦ أشهر. هل تخطط للسفر؟ تحقّق من صلاحية جوازك قبل الحجز.',
			'notifications.documents.passportFiveMonths' => ({required Object expiry}) => 'تنتهي الصلاحية في ${expiry} · تبقّى ٥ أشهر. تحقّق من الوثائق المطلوبة لتجديد جوازك.',
			'notifications.documents.passportFourMonths' => ({required Object expiry}) => 'تنتهي الصلاحية في ${expiry} · تبقّى ٤ أشهر. خصّص بعض الوقت لبدء إجراءات التجديد.',
			'notifications.documents.passportThreeMonths' => ({required Object expiry}) => 'تنتهي الصلاحية في ${expiry} · تبقّى ٣ أشهر. إذا كنت بحاجة إلى موعد، فهذا وقت مناسب لحجزه.',
			'notifications.documents.passportTwoMonths' => ({required Object expiry}) => 'تنتهي الصلاحية في ${expiry} · تبقّى شهران. قدّم طلب التجديد أو تابع حالته إذا كنت قد قدّمته.',
			'notifications.documents.passportOneMonth' => ({required Object expiry}) => 'تنتهي الصلاحية في ${expiry} · تبقّى شهر واحد. إذا لم تجدّد جوازك بعد، اجعل التجديد أولوية.',
			_ => null,
		};
	}
}
