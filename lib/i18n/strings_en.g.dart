///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

part of 'strings.g.dart';

// Path: <root>
typedef TranslationsEn = Translations; // ignore: unused_element
class Translations with BaseTranslations<AppLocale, Translations> {
	/// Returns the current translations of the given [context].
	///
	/// Usage:
	/// final t = Translations.of(context);
	static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	Translations({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.en,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <en>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	dynamic operator[](String key) => _meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations
	late final Translations$home$en home = Translations$home$en._(_root);
	late final Translations$navigation$en navigation = Translations$navigation$en._(_root);
	late final Translations$theme$en theme = Translations$theme$en._(_root);
	late final Translations$language$en language = Translations$language$en._(_root);
	late final Translations$tasks$en tasks = Translations$tasks$en._(_root);
}

// Path: home
class Translations$home$en {
	Translations$home$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Ready for today?'
	String get readyForToday => 'Ready for today?';

	/// en: 'Good morning'
	String get goodMorning => 'Good morning';

	/// en: 'Good afternoon'
	String get goodAfternoon => 'Good afternoon';

	/// en: 'Good evening'
	String get goodEvening => 'Good evening';

	late final Translations$home$quickActions$en quickActions = Translations$home$quickActions$en._(_root);
}

// Path: navigation
class Translations$navigation$en {
	Translations$navigation$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Home'
	String get home => 'Home';

	/// en: 'Tasks'
	String get tasks => 'Tasks';

	/// en: 'Growth'
	String get growth => 'Growth';

	/// en: 'Calendar'
	String get calendar => 'Calendar';

	/// en: 'Documents'
	String get documents => 'Documents';
}

// Path: theme
class Translations$theme$en {
	Translations$theme$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Light'
	String get light => 'Light';

	/// en: 'Dark'
	String get dark => 'Dark';

	/// en: 'System'
	String get system => 'System';

	/// en: 'Change theme'
	String get changeTheme => 'Change theme';
}

// Path: language
class Translations$language$en {
	Translations$language$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Change language'
	String get changeLanguage => 'Change language';
}

// Path: tasks
class Translations$tasks$en {
	Translations$tasks$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Add Task'
	String get addTask => 'Add Task';

	/// en: 'Add New Task'
	String get addNewTask => 'Add New Task';

	/// en: 'Task Title'
	String get taskTitle => 'Task Title';

	/// en: 'Enter task title...'
	String get taskTitleHint => 'Enter task title...';

	/// en: 'Please enter a task title'
	String get taskTitleRequired => 'Please enter a task title';

	/// en: 'Search tasks by title or tag...'
	String get searchHint => 'Search tasks by title or tag...';

	/// en: 'My Tasks'
	String get myTasks => 'My Tasks';

	/// en: 'Task "$title" saved successfully!'
	String taskSaved({required Object title}) => 'Task "${title}" saved successfully!';

	/// en: 'Priority'
	String get priority => 'Priority';

	late final Translations$tasks$priorities$en priorities = Translations$tasks$priorities$en._(_root);

	/// en: 'Category / Tags'
	String get category => 'Category / Tags';

	late final Translations$tasks$categories$en categories = Translations$tasks$categories$en._(_root);

	/// en: 'Due Date'
	String get dueDate => 'Due Date';

	/// en: 'Due Time'
	String get dueTime => 'Due Time';

	/// en: 'Local Offline Reminder'
	String get localReminder => 'Local Offline Reminder';

	/// en: 'Notify 15 min prior'
	String get reminderDescription => 'Notify 15 min prior';

	/// en: 'Save Task'
	String get saveTask => 'Save Task';

	/// en: 'Close'
	String get close => 'Close';

	late final Translations$tasks$filters$en filters = Translations$tasks$filters$en._(_root);
}

// Path: home.quickActions
class Translations$home$quickActions$en {
	Translations$home$quickActions$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Task'
	String get task => 'Task';

	/// en: 'Goal'
	String get goal => 'Goal';

	/// en: 'Doc'
	String get document => 'Doc';
}

// Path: tasks.priorities
class Translations$tasks$priorities$en {
	Translations$tasks$priorities$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Low'
	String get low => 'Low';

	/// en: 'Medium'
	String get medium => 'Medium';

	/// en: 'High'
	String get high => 'High';
}

// Path: tasks.categories
class Translations$tasks$categories$en {
	Translations$tasks$categories$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Work'
	String get work => 'Work';

	/// en: 'Study'
	String get study => 'Study';

	/// en: 'Health'
	String get health => 'Health';

	/// en: 'Personal'
	String get personal => 'Personal';

	/// en: 'Other'
	String get other => 'Other';
}

// Path: tasks.filters
class Translations$tasks$filters$en {
	Translations$tasks$filters$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Today'
	String get today => 'Today';

	/// en: 'All'
	String get all => 'All';

	/// en: 'Upcoming'
	String get upcoming => 'Upcoming';

	/// en: 'Completed'
	String get completed => 'Completed';

	/// en: 'High Priority'
	String get highPriority => 'High Priority';

	/// en: 'Medium Priority'
	String get mediumPriority => 'Medium Priority';

	/// en: 'Low Priority'
	String get lowPriority => 'Low Priority';
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'home.readyForToday' => 'Ready for today?',
			'home.goodMorning' => 'Good morning',
			'home.goodAfternoon' => 'Good afternoon',
			'home.goodEvening' => 'Good evening',
			'home.quickActions.task' => 'Task',
			'home.quickActions.goal' => 'Goal',
			'home.quickActions.document' => 'Doc',
			'navigation.home' => 'Home',
			'navigation.tasks' => 'Tasks',
			'navigation.growth' => 'Growth',
			'navigation.calendar' => 'Calendar',
			'navigation.documents' => 'Documents',
			'theme.light' => 'Light',
			'theme.dark' => 'Dark',
			'theme.system' => 'System',
			'theme.changeTheme' => 'Change theme',
			'language.changeLanguage' => 'Change language',
			'tasks.addTask' => 'Add Task',
			'tasks.addNewTask' => 'Add New Task',
			'tasks.taskTitle' => 'Task Title',
			'tasks.taskTitleHint' => 'Enter task title...',
			'tasks.taskTitleRequired' => 'Please enter a task title',
			'tasks.searchHint' => 'Search tasks by title or tag...',
			'tasks.myTasks' => 'My Tasks',
			'tasks.taskSaved' => ({required Object title}) => 'Task "${title}" saved successfully!',
			'tasks.priority' => 'Priority',
			'tasks.priorities.low' => 'Low',
			'tasks.priorities.medium' => 'Medium',
			'tasks.priorities.high' => 'High',
			'tasks.category' => 'Category / Tags',
			'tasks.categories.work' => 'Work',
			'tasks.categories.study' => 'Study',
			'tasks.categories.health' => 'Health',
			'tasks.categories.personal' => 'Personal',
			'tasks.categories.other' => 'Other',
			'tasks.dueDate' => 'Due Date',
			'tasks.dueTime' => 'Due Time',
			'tasks.localReminder' => 'Local Offline Reminder',
			'tasks.reminderDescription' => 'Notify 15 min prior',
			'tasks.saveTask' => 'Save Task',
			'tasks.close' => 'Close',
			'tasks.filters.today' => 'Today',
			'tasks.filters.all' => 'All',
			'tasks.filters.upcoming' => 'Upcoming',
			'tasks.filters.completed' => 'Completed',
			'tasks.filters.highPriority' => 'High Priority',
			'tasks.filters.mediumPriority' => 'Medium Priority',
			'tasks.filters.lowPriority' => 'Low Priority',
			_ => null,
		};
	}
}
