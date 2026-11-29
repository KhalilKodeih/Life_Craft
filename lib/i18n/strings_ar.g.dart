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
	@override late final _Translations$tasks$ar tasks = _Translations$tasks$ar._(_root);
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
	@override String get calendar => 'التقويم';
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
	@override String get priority => 'الأولوية';
	@override late final _Translations$tasks$priorities$ar priorities = _Translations$tasks$priorities$ar._(_root);
	@override String get category => 'الفئة / الوسوم';
	@override late final _Translations$tasks$categories$ar categories = _Translations$tasks$categories$ar._(_root);
	@override String get dueDate => 'تاريخ الاستحقاق';
	@override String get dueTime => 'وقت الاستحقاق';
	@override String get localReminder => 'تذكير محلي دون إنترنت';
	@override String get reminderDescription => 'إشعار قبل 15 دقيقة';
	@override String get saveTask => 'حفظ المهمة';
	@override String get close => 'إغلاق';
	@override late final _Translations$tasks$filters$ar filters = _Translations$tasks$filters$ar._(_root);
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
	@override String get today => 'اليوم';
	@override String get all => 'الكل';
	@override String get upcoming => 'القادمة';
	@override String get completed => 'المكتملة';
	@override String get highPriority => 'أولوية عالية';
	@override String get mediumPriority => 'أولوية متوسطة';
	@override String get lowPriority => 'أولوية منخفضة';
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
			'home.quickActions.task' => 'مهمة',
			'home.quickActions.goal' => 'هدف',
			'home.quickActions.document' => 'مستند',
			'navigation.home' => 'الرئيسية',
			'navigation.tasks' => 'المهام',
			'navigation.growth' => 'التطور',
			'navigation.calendar' => 'التقويم',
			'navigation.documents' => 'المستندات',
			'theme.light' => 'فاتح',
			'theme.dark' => 'داكن',
			'theme.system' => 'النظام',
			'theme.changeTheme' => 'تغيير المظهر',
			'language.changeLanguage' => 'تغيير اللغة',
			'tasks.addTask' => 'إضافة مهمة',
			'tasks.addNewTask' => 'إضافة مهمة جديدة',
			'tasks.taskTitle' => 'عنوان المهمة',
			'tasks.taskTitleHint' => 'أدخل عنوان المهمة...',
			'tasks.taskTitleRequired' => 'يرجى إدخال عنوان المهمة',
			'tasks.searchHint' => 'ابحث عن المهام بالعنوان أو الوسم...',
			'tasks.myTasks' => 'مهامي',
			'tasks.taskSaved' => ({required Object title}) => 'تم حفظ المهمة "${title}" بنجاح!',
			'tasks.priority' => 'الأولوية',
			'tasks.priorities.low' => 'منخفضة',
			'tasks.priorities.medium' => 'متوسطة',
			'tasks.priorities.high' => 'عالية',
			'tasks.category' => 'الفئة / الوسوم',
			'tasks.categories.work' => 'العمل',
			'tasks.categories.study' => 'الدراسة',
			'tasks.categories.health' => 'الصحة',
			'tasks.categories.personal' => 'شخصي',
			'tasks.categories.other' => 'أخرى',
			'tasks.dueDate' => 'تاريخ الاستحقاق',
			'tasks.dueTime' => 'وقت الاستحقاق',
			'tasks.localReminder' => 'تذكير محلي دون إنترنت',
			'tasks.reminderDescription' => 'إشعار قبل 15 دقيقة',
			'tasks.saveTask' => 'حفظ المهمة',
			'tasks.close' => 'إغلاق',
			'tasks.filters.today' => 'اليوم',
			'tasks.filters.all' => 'الكل',
			'tasks.filters.upcoming' => 'القادمة',
			'tasks.filters.completed' => 'المكتملة',
			'tasks.filters.highPriority' => 'أولوية عالية',
			'tasks.filters.mediumPriority' => 'أولوية متوسطة',
			'tasks.filters.lowPriority' => 'أولوية منخفضة',
			_ => null,
		};
	}
}
