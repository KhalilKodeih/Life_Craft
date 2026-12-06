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
	late final Translations$growth$en growth = Translations$growth$en._(_root);
	late final Translations$tasks$en tasks = Translations$tasks$en._(_root);
	late final Translations$documents$en documents = Translations$documents$en._(_root);
	late final Translations$notifications$en notifications = Translations$notifications$en._(_root);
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

	/// en: 'Today's tasks'
	String get todayTasks => 'Today\'s tasks';

	/// en: 'Daily progress'
	String get dailyProgress => 'Daily progress';

	/// en: '$completed of $total tasks completed'
	String progressDescription({required Object completed, required Object total}) => '${completed} of ${total} tasks completed';

	/// en: 'View all'
	String get viewAll => 'View all';

	/// en: 'No tasks for today'
	String get noTodayTasks => 'No tasks for today';

	/// en: 'Add a task to start planning your day.'
	String get noTodayTasksDescription => 'Add a task to start planning your day.';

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

// Path: growth
class Translations$growth$en {
	Translations$growth$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Reminder'
	String get reminder => 'Reminder';

	/// en: 'Off'
	String get reminderOff => 'Off';

	/// en: 'Turn off reminder'
	String get removeReminder => 'Turn off reminder';

	/// en: 'Log progress'
	String get logProgress => 'Log progress';

	/// en: 'Log practice'
	String get logPractice => 'Log practice';

	/// en: 'Undo one manual entry'
	String get undoProgress => 'Undo one manual entry';

	/// en: 'Milestones'
	String get milestones => 'Milestones';

	/// en: 'Linked tasks'
	String get linkedTasks => 'Linked tasks';

	/// en: 'Each completed linked task adds one to your progress.'
	String get linkTasksHint => 'Each completed linked task adds one to your progress.';

	/// en: 'Create a task in Tasks to link it here.'
	String get noTasksToLink => 'Create a task in Tasks to link it here.';

	/// en: 'Complete'
	String get taskComplete => 'Complete';

	/// en: 'Pending'
	String get taskPending => 'Pending';

	/// en: 'Archived completed task'
	String get archivedTask => 'Archived completed task';

	/// en: 'Unavailable task'
	String get unavailableTask => 'Unavailable task';

	/// en: '$done of $total linked tasks complete'
	String linkedTaskCount({required Object done, required Object total}) => '${done} of ${total} linked tasks complete';

	/// en: '$done of $total scheduled check-ins complete this week'
	String weeklyCheckIns({required Object done, required Object total}) => '${done} of ${total} scheduled check-ins complete this week';

	/// en: 'Retry loading linked tasks'
	String get retryLinkedTasks => 'Retry loading linked tasks';

	/// en: '$days-day streak'
	String streak({required Object days}) => '${days}-day streak';

	/// en: '$percent weekly completion'
	String weeklyCompletion({required Object percent}) => '${percent} weekly completion';

	/// en: 'Days in a row with all scheduled habits checked off.'
	String get streakHint => 'Days in a row with all scheduled habits checked off.';

	/// en: 'Weekly Rhythm'
	String get weeklyRhythm => 'Weekly Rhythm';

	/// en: 'Consistency Score'
	String get consistencyScore => 'Consistency Score';

	/// en: 'Average daily completion across scheduled days so far this week.'
	String get consistencyHint => 'Average daily completion across scheduled days so far this week.';

	/// en: '$percent average'
	String consistencyIndex({required Object percent}) => '${percent} average';

	/// en: '$day: $done of $total complete'
	String dayProgress({required Object day, required Object done, required Object total}) => '${day}: ${done} of ${total} complete';

	/// en: '$day: No habits scheduled'
	String noScheduledHabits({required Object day}) => '${day}: No habits scheduled';

	/// en: '$day: Upcoming'
	String futureDay({required Object day}) => '${day}: Upcoming';

	/// en: 'Today's Habits'
	String get todayHabits => 'Today\'s Habits';

	/// en: 'All Habits'
	String get allHabits => 'All Habits';

	/// en: 'New Habit'
	String get addHabit => 'New Habit';

	/// en: 'Edit Habit'
	String get editHabit => 'Edit Habit';

	/// en: 'Reorder'
	String get reorder => 'Reorder';

	/// en: 'Done'
	String get finishReorder => 'Done';

	/// en: 'Add a habit to start tracking your week.'
	String get emptyHabits => 'Add a habit to start tracking your week.';

	/// en: 'You have no habits scheduled today.'
	String get noHabitsToday => 'You have no habits scheduled today.';

	/// en: 'Daily'
	String get daily => 'Daily';

	/// en: 'Monday to Friday'
	String get weekdays => 'Monday to Friday';

	/// en: 'Schedule'
	String get schedule => 'Schedule';

	/// en: '$days-day streak'
	String habitStreak({required Object days}) => '${days}-day streak';

	/// en: 'Key Goals'
	String get goals => 'Key Goals';

	/// en: 'New Goal'
	String get newGoal => 'New Goal';

	/// en: 'Edit Goal'
	String get editGoal => 'Edit Goal';

	/// en: 'Add a goal to track your progress.'
	String get emptyGoals => 'Add a goal to track your progress.';

	/// en: 'Skills Growth'
	String get skills => 'Skills Growth';

	/// en: 'New Skill'
	String get newSkill => 'New Skill';

	/// en: 'Edit Skill'
	String get editSkill => 'Edit Skill';

	/// en: 'Add a skill to track your practice.'
	String get emptySkills => 'Add a skill to track your practice.';

	/// en: '$done / $target'
	String goalProgress({required Object done, required Object target}) => '${done} / ${target}';

	/// en: '$done / $target practice sessions'
	String skillProgress({required Object done, required Object target}) => '${done} / ${target} practice sessions';

	/// en: '$percent complete'
	String percentComplete({required Object percent}) => '${percent} complete';

	/// en: 'Target count'
	String get target => 'Target count';

	/// en: 'Completed count'
	String get completed => 'Completed count';

	/// en: 'Target practice sessions'
	String get targetSessions => 'Target practice sessions';

	/// en: 'Completed practice sessions'
	String get completedSessions => 'Completed practice sessions';

	/// en: 'Name'
	String get name => 'Name';

	/// en: 'Enter a name.'
	String get nameRequired => 'Enter a name.';

	/// en: 'Enter a whole number greater than zero.'
	String get targetRequired => 'Enter a whole number greater than zero.';

	/// en: 'Enter a whole number from zero to the target.'
	String get completedInvalid => 'Enter a whole number from zero to the target.';

	/// en: 'Save'
	String get save => 'Save';

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Edit'
	String get edit => 'Edit';

	/// en: 'Delete'
	String get delete => 'Delete';

	/// en: 'Delete this entry?'
	String get deleteTitle => 'Delete this entry?';

	/// en: '“$name” will be removed.'
	String deleteMessage({required Object name}) => '“${name}” will be removed.';

	/// en: 'Growth data could not be loaded.'
	String get loadFailed => 'Growth data could not be loaded.';

	/// en: 'This growth item no longer exists.'
	String get reminderItemMissing => 'This growth item no longer exists.';

	/// en: 'Your change could not be saved.'
	String get saveFailed => 'Your change could not be saved.';

	/// en: 'Retry'
	String get retry => 'Retry';

	/// en: 'Small steps, repeated often, build lasting habits.'
	String get quote => 'Small steps, repeated often, build lasting habits.';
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

	/// en: 'Unable to save task. Please try again.'
	String get taskSaveError => 'Unable to save task. Please try again.';

	/// en: 'Priority'
	String get priority => 'Priority';

	/// en: 'No tasks found'
	String get noTasks => 'No tasks found';

	/// en: 'Add a task to get started.'
	String get noTasksDescription => 'Add a task to get started.';

	/// en: 'No matching tasks'
	String get noMatchingTasks => 'No matching tasks';

	/// en: 'Try changing your filters or search.'
	String get noMatchingTasksDescription => 'Try changing your filters or search.';

	/// en: 'Unable to load tasks. Please try again.'
	String get taskLoadError => 'Unable to load tasks. Please try again.';

	/// en: 'This task no longer exists.'
	String get reminderTaskMissing => 'This task no longer exists.';

	/// en: 'Unable to update task. Please try again.'
	String get taskUpdateError => 'Unable to update task. Please try again.';

	/// en: 'Retry'
	String get retry => 'Retry';

	/// en: 'The due date cannot be in the past.'
	String get pastDateError => 'The due date cannot be in the past.';

	/// en: 'Overdue'
	String get overdue => 'Overdue';

	/// en: '$days days overdue'
	String daysOverdue({required Object days}) => '${days} days overdue';

	/// en: 'Just overdue'
	String get justOverdue => 'Just overdue';

	/// en: '1 minute overdue'
	String get oneMinuteOverdue => '1 minute overdue';

	/// en: '$minutes minutes overdue'
	String minutesOverdue({required Object minutes}) => '${minutes} minutes overdue';

	/// en: '1 hour overdue'
	String get oneHourOverdue => '1 hour overdue';

	/// en: '$hours hours overdue'
	String hoursOverdue({required Object hours}) => '${hours} hours overdue';

	/// en: '1 day overdue'
	String get oneDayOverdue => '1 day overdue';

	late final Translations$tasks$priorities$en priorities = Translations$tasks$priorities$en._(_root);

	/// en: 'Category / Tags'
	String get category => 'Category / Tags';

	/// en: 'Add category'
	String get addCategory => 'Add category';

	/// en: 'Enter a category name'
	String get categoryNameRequired => 'Enter a category name';

	/// en: 'Add'
	String get addCategoryAction => 'Add';

	/// en: 'Category name is reserved or already exists'
	String get categoryNameConflict => 'Category name is reserved or already exists';

	/// en: 'Could not add category'
	String get categoryCreateError => 'Could not add category';

	late final Translations$tasks$categories$en categories = Translations$tasks$categories$en._(_root);

	/// en: 'Due Date'
	String get dueDate => 'Due Date';

	/// en: 'Due Time'
	String get dueTime => 'Due Time';

	/// en: 'Task description'
	String get taskDescription => 'Task description';

	/// en: 'Enter a description (optional)'
	String get taskDescriptionHint => 'Enter a description (optional)';

	/// en: 'Edit Task'
	String get editTask => 'Edit Task';

	/// en: 'Save Changes'
	String get saveChanges => 'Save Changes';

	/// en: 'Delete Task'
	String get deleteTask => 'Delete Task';

	/// en: 'Delete task?'
	String get deleteConfirmationTitle => 'Delete task?';

	/// en: 'Are you sure you want to delete this task? This action cannot be undone.'
	String get deleteConfirmationMessage => 'Are you sure you want to delete this task? This action cannot be undone.';

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Delete'
	String get delete => 'Delete';

	/// en: 'Task "$title" updated successfully!'
	String taskUpdated({required Object title}) => 'Task "${title}" updated successfully!';

	/// en: 'Task "$title" deleted successfully!'
	String taskDeleted({required Object title}) => 'Task "${title}" deleted successfully!';

	/// en: 'Failed to delete task. Please try again.'
	String get taskDeleteError => 'Failed to delete task. Please try again.';

	/// en: 'No time selected'
	String get noDueTime => 'No time selected';

	/// en: 'Remove time'
	String get clearDueTime => 'Remove time';

	/// en: 'Optional'
	String get optional => 'Optional';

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

// Path: documents
class Translations$documents$en {
	Translations$documents$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Documents'
	String get title => 'Documents';

	/// en: 'My Documents'
	String get myDocuments => 'My Documents';

	/// en: '$count of $total'
	String documentCount({required Object count, required Object total}) => '${count} of ${total}';

	/// en: 'Add Document'
	String get addDocument => 'Add Document';

	/// en: 'Add New Document'
	String get addNewDocument => 'Add New Document';

	/// en: 'Edit Document'
	String get editDocument => 'Edit Document';

	/// en: 'Delete Document'
	String get deleteDocument => 'Delete Document';

	/// en: 'Renew Document'
	String get renewDocument => 'Renew Document';

	/// en: 'View Document'
	String get viewDocument => 'View Document';

	/// en: 'Document Title'
	String get documentTitle => 'Document Title';

	/// en: 'Enter document title...'
	String get documentTitleHint => 'Enter document title...';

	/// en: 'Document Number'
	String get documentNumber => 'Document Number';

	/// en: 'Enter document number (optional)'
	String get documentNumberHint => 'Enter document number (optional)';

	/// en: 'Category'
	String get category => 'Category';

	/// en: 'Optional'
	String get optional => 'Optional';

	late final Translations$documents$actions$en actions = Translations$documents$actions$en._(_root);
	late final Translations$documents$storage$en storage = Translations$documents$storage$en._(_root);
	late final Translations$documents$search$en search = Translations$documents$search$en._(_root);
	late final Translations$documents$filters$en filters = Translations$documents$filters$en._(_root);
	late final Translations$documents$categories$en categories = Translations$documents$categories$en._(_root);
	late final Translations$documents$categoryManagement$en categoryManagement = Translations$documents$categoryManagement$en._(_root);
	late final Translations$documents$expiry$en expiry = Translations$documents$expiry$en._(_root);
	late final Translations$documents$reminders$en reminders = Translations$documents$reminders$en._(_root);
	late final Translations$documents$filePicker$en filePicker = Translations$documents$filePicker$en._(_root);
	late final Translations$documents$forms$en forms = Translations$documents$forms$en._(_root);
	late final Translations$documents$renewal$en renewal = Translations$documents$renewal$en._(_root);
	late final Translations$documents$emptyStates$en emptyStates = Translations$documents$emptyStates$en._(_root);
	late final Translations$documents$dialogs$en dialogs = Translations$documents$dialogs$en._(_root);
	late final Translations$documents$validation$en validation = Translations$documents$validation$en._(_root);
	late final Translations$documents$messages$en messages = Translations$documents$messages$en._(_root);
	late final Translations$documents$errors$en errors = Translations$documents$errors$en._(_root);
}

// Path: notifications
class Translations$notifications$en {
	Translations$notifications$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$notifications$growth$en growth = Translations$notifications$growth$en._(_root);

	/// en: '\\bpassports?\\b'
	String get passportNamePattern => '\\bpassports?\\b';

	late final Translations$notifications$tasks$en tasks = Translations$notifications$tasks$en._(_root);
	late final Translations$notifications$documents$en documents = Translations$notifications$documents$en._(_root);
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

	/// en: 'Filters'
	String get title => 'Filters';

	/// en: 'Due date range'
	String get dueDateRange => 'Due date range';

	/// en: 'Select date range'
	String get selectDateRange => 'Select date range';

	/// en: '$start – $end'
	String dateRangeValue({required Object start, required Object end}) => '${start} – ${end}';

	/// en: 'Clear date range'
	String get clearDateRange => 'Clear date range';

	/// en: 'Reset'
	String get reset => 'Reset';

	/// en: 'Apply filters'
	String get apply => 'Apply filters';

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

// Path: documents.actions
class Translations$documents$actions$en {
	Translations$documents$actions$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Add'
	String get add => 'Add';

	/// en: 'Save'
	String get save => 'Save';

	/// en: 'Save Document'
	String get saveDocument => 'Save Document';

	/// en: 'Save Changes'
	String get saveChanges => 'Save Changes';

	/// en: 'Save Renewed Document'
	String get saveRenewedDocument => 'Save Renewed Document';

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Close'
	String get close => 'Close';

	/// en: 'Delete'
	String get delete => 'Delete';

	/// en: 'Edit'
	String get edit => 'Edit';

	/// en: 'View'
	String get view => 'View';

	/// en: 'Renew'
	String get renew => 'Renew';

	/// en: 'Rename'
	String get rename => 'Rename';

	/// en: 'Remove'
	String get remove => 'Remove';

	/// en: 'Replace'
	String get replace => 'Replace';

	/// en: 'Done'
	String get done => 'Done';

	/// en: 'Manage'
	String get manage => 'Manage';

	/// en: 'Retry'
	String get retry => 'Retry';

	/// en: 'Clear filters'
	String get clearFilters => 'Clear filters';

	/// en: 'Clear search'
	String get clearSearch => 'Clear search';
}

// Path: documents.storage
class Translations$documents$storage$en {
	Translations$documents$storage$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Document Storage'
	String get title => 'Document Storage';

	/// en: 'Document Vault'
	String get vaultTitle => 'Document Vault';

	/// en: 'Your important documents in one place'
	String get vaultDescription => 'Your important documents in one place';

	/// en: 'Stored locally · Available offline'
	String get offlineStatus => 'Stored locally · Available offline';

	/// en: 'Local Storage'
	String get localStorage => 'Local Storage';

	/// en: 'Stored locally on your device'
	String get storedLocally => 'Stored locally on your device';

	/// en: 'Available offline'
	String get offlineAccess => 'Available offline';

	/// en: 'Total Documents'
	String get totalDocuments => 'Total Documents';

	/// en: 'Storage Used'
	String get storageUsed => 'Storage Used';

	/// en: 'Files'
	String get files => 'Files';

	/// en: 'B'
	String get bytes => 'B';

	/// en: 'KB'
	String get kilobytes => 'KB';

	/// en: 'MB'
	String get megabytes => 'MB';

	/// en: 'GB'
	String get gigabytes => 'GB';
}

// Path: documents.search
class Translations$documents$search$en {
	Translations$documents$search$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Search documents...'
	String get hint => 'Search documents...';

	/// en: 'Search by title, category, file name or document number'
	String get description => 'Search by title, category, file name or document number';
}

// Path: documents.filters
class Translations$documents$filters$en {
	Translations$documents$filters$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'All'
	String get all => 'All';

	/// en: 'Valid'
	String get valid => 'Valid';

	/// en: 'Expiring'
	String get expiring => 'Expiring';

	/// en: 'Expired'
	String get expired => 'Expired';

	/// en: 'No Expiry'
	String get noExpiry => 'No Expiry';

	/// en: 'All Categories'
	String get allCategories => 'All Categories';

	/// en: 'Categories'
	String get categories => 'Categories';
}

// Path: documents.categories
class Translations$documents$categories$en {
	Translations$documents$categories$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Personal'
	String get personal => 'Personal';

	/// en: 'Health'
	String get health => 'Health';

	/// en: 'Identity'
	String get identity => 'Identity';

	/// en: 'Vehicle'
	String get vehicle => 'Vehicle';

	/// en: 'Education'
	String get education => 'Education';

	/// en: 'Employment'
	String get employment => 'Employment';

	/// en: 'Financial'
	String get financial => 'Financial';

	/// en: 'Legal'
	String get legal => 'Legal';

	/// en: 'Other'
	String get other => 'Other';
}

// Path: documents.categoryManagement
class Translations$documents$categoryManagement$en {
	Translations$documents$categoryManagement$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Manage Categories'
	String get title => 'Manage Categories';

	/// en: 'Organize your document categories'
	String get subtitle => 'Organize your document categories';

	/// en: 'Default Categories'
	String get defaultCategories => 'Default Categories';

	/// en: 'Custom Categories'
	String get customCategories => 'Custom Categories';

	/// en: 'Add Category'
	String get addCategory => 'Add Category';

	/// en: 'Rename Category'
	String get renameCategory => 'Rename Category';

	/// en: 'Delete Category'
	String get deleteCategory => 'Delete Category';

	/// en: 'Category Name'
	String get categoryName => 'Category Name';

	/// en: 'Enter category name...'
	String get categoryNameHint => 'Enter category name...';

	/// en: 'New Category Name'
	String get newCategoryName => 'New Category Name';

	/// en: 'Current Category Name'
	String get currentCategoryName => 'Current Category Name';

	/// en: 'No custom categories'
	String get noCustomCategories => 'No custom categories';

	/// en: 'Create your own categories to organize your documents.'
	String get noCustomCategoriesDescription => 'Create your own categories to organize your documents.';

	/// en: 'Default categories cannot be renamed or deleted.'
	String get defaultCategoryProtected => 'Default categories cannot be renamed or deleted.';

	/// en: 'Documents: $count'
	String documentCount({required Object count}) => 'Documents: ${count}';

	/// en: 'Document count unavailable'
	String get documentCountUnavailable => 'Document count unavailable';

	/// en: 'All documents in this category will be updated automatically.'
	String get renameDescription => 'All documents in this category will be updated automatically.';

	/// en: 'Documents in deleted categories will be moved to Other.'
	String get deleteDescription => 'Documents in deleted categories will be moved to Other.';

	/// en: 'Are you sure you want to delete "$name"?'
	String deleteConfirmation({required Object name}) => 'Are you sure you want to delete "${name}"?';

	/// en: '$count documents will be moved to Other.'
	String moveDocuments({required Object count}) => '${count} documents will be moved to Other.';

	/// en: 'Your documents and files will not be deleted.'
	String get filesPreserved => 'Your documents and files will not be deleted.';

	/// en: 'Category created successfully.'
	String get categoryCreated => 'Category created successfully.';

	/// en: 'Category renamed successfully.'
	String get categoryRenamed => 'Category renamed successfully.';

	/// en: 'Category deleted successfully.'
	String get categoryDeleted => 'Category deleted successfully.';

	/// en: 'Unable to load categories.'
	String get loadError => 'Unable to load categories.';

	/// en: 'Unable to create category.'
	String get createError => 'Unable to create category.';

	/// en: 'Unable to complete category renaming.'
	String get renameError => 'Unable to complete category renaming.';

	/// en: 'Unable to complete category deletion.'
	String get deleteError => 'Unable to complete category deletion.';

	/// en: 'The operation could not be completed. Check your categories and documents.'
	String get operationError => 'The operation could not be completed. Check your categories and documents.';

	/// en: 'Check your documents and retry using the same category name.'
	String get renameRetry => 'Check your documents and retry using the same category name.';
}

// Path: documents.expiry
class Translations$documents$expiry$en {
	Translations$documents$expiry$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Issue Date'
	String get issueDate => 'Issue Date';

	/// en: 'Expiry Date'
	String get expiryDate => 'Expiry Date';

	/// en: 'Select issue date'
	String get selectIssueDate => 'Select issue date';

	/// en: 'Select expiry date'
	String get selectExpiryDate => 'Select expiry date';

	/// en: 'Has Expiry Date'
	String get hasExpiry => 'Has Expiry Date';

	/// en: 'Track when this document expires'
	String get hasExpiryDescription => 'Track when this document expires';

	/// en: 'No expiry date'
	String get noExpiryDate => 'No expiry date';

	/// en: 'Valid'
	String get valid => 'Valid';

	/// en: 'Expiring Soon'
	String get expiringSoon => 'Expiring Soon';

	/// en: 'Expired'
	String get expired => 'Expired';

	/// en: 'Expires today'
	String get expiresToday => 'Expires today';

	/// en: 'Expires tomorrow'
	String get expiresTomorrow => 'Expires tomorrow';

	/// en: 'Expires in $days days'
	String expiresInDays({required Object days}) => 'Expires in ${days} days';

	/// en: 'Expired yesterday'
	String get expiredYesterday => 'Expired yesterday';

	/// en: 'Expired $days days ago'
	String expiredDaysAgo({required Object days}) => 'Expired ${days} days ago';

	/// en: 'You have an expired document'
	String get expiredDocumentAlert => 'You have an expired document';

	/// en: 'You have $count expired documents'
	String expiredDocumentsAlert({required Object count}) => 'You have ${count} expired documents';

	/// en: 'Review and renew your expired documents.'
	String get alertDescription => 'Review and renew your expired documents.';

	/// en: 'View Expired Documents'
	String get viewExpired => 'View Expired Documents';

	/// en: 'Clear date'
	String get clearDate => 'Clear date';
}

// Path: documents.reminders
class Translations$documents$reminders$en {
	Translations$documents$reminders$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Expiry Reminder'
	String get title => 'Expiry Reminder';

	/// en: 'Enable Reminder'
	String get enable => 'Enable Reminder';

	/// en: 'Enable reminders for this document's expiry date.'
	String get description => 'Enable reminders for this document\'s expiry date.';

	/// en: 'Reminder enabled'
	String get enabled => 'Reminder enabled';

	/// en: 'Reminder disabled'
	String get disabled => 'Reminder disabled';

	/// en: 'Reminder preference saved. Notifications are not yet available.'
	String get notificationPending => 'Reminder preference saved. Notifications are not yet available.';
}

// Path: documents.filePicker
class Translations$documents$filePicker$en {
	Translations$documents$filePicker$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Document File'
	String get title => 'Document File';

	/// en: 'Upload Document'
	String get uploadFile => 'Upload Document';

	/// en: 'Browse Files'
	String get browseFiles => 'Browse Files';

	/// en: 'Capture Photo'
	String get capturePhoto => 'Capture Photo';

	/// en: 'Replace File'
	String get replaceFile => 'Replace File';

	/// en: 'Remove File'
	String get removeFile => 'Remove File';

	/// en: 'Selected File'
	String get selectedFile => 'Selected File';

	/// en: 'File selected successfully'
	String get fileSelected => 'File selected successfully';

	/// en: 'PDF, JPG, JPEG, PNG'
	String get supportedFormats => 'PDF, JPG, JPEG, PNG';

	/// en: 'Maximum file size: $size MB'
	String maximumSize({required Object size}) => 'Maximum file size: ${size} MB';

	/// en: 'Choose a file or take a photo'
	String get uploadDescription => 'Choose a file or take a photo';

	/// en: 'Processing file...'
	String get loading => 'Processing file...';

	/// en: 'Existing File'
	String get existingFile => 'Existing File';

	/// en: 'The original file will remain unchanged.'
	String get readOnlyFile => 'The original file will remain unchanged.';

	/// en: 'File Type'
	String get fileType => 'File Type';

	/// en: 'File Size'
	String get fileSize => 'File Size';
}

// Path: documents.forms
class Translations$documents$forms$en {
	Translations$documents$forms$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Organize and keep track of your important documents.'
	String get addSubtitle => 'Organize and keep track of your important documents.';

	/// en: 'Update your document information.'
	String get editSubtitle => 'Update your document information.';

	/// en: 'Upload a renewed version of your document.'
	String get renewSubtitle => 'Upload a renewed version of your document.';

	/// en: 'Document Details'
	String get documentDetails => 'Document Details';

	/// en: 'Expiry Details'
	String get expiryDetails => 'Expiry Details';

	/// en: 'Saving...'
	String get saving => 'Saving...';

	/// en: 'Updating...'
	String get updating => 'Updating...';

	/// en: 'Processing...'
	String get processing => 'Processing...';
}

// Path: documents.renewal
class Translations$documents$renewal$en {
	Translations$documents$renewal$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Renew Document'
	String get title => 'Renew Document';

	/// en: 'Choose how to handle your previous document.'
	String get description => 'Choose how to handle your previous document.';

	/// en: 'Previous Document'
	String get previousDocument => 'Previous Document';

	/// en: 'Replace Previous Document'
	String get replacePrevious => 'Replace Previous Document';

	/// en: 'Remove the previous document after the renewed document is saved.'
	String get replaceDescription => 'Remove the previous document after the renewed document is saved.';

	/// en: 'Keep Both Documents'
	String get keepBoth => 'Keep Both Documents';

	/// en: 'Keep the previous document and save the renewed version separately.'
	String get keepBothDescription => 'Keep the previous document and save the renewed version separately.';

	/// en: 'Recommended'
	String get recommended => 'Recommended';

	/// en: 'Your previous document will remain available until the renewed document is saved successfully.'
	String get safetyMessage => 'Your previous document will remain available until the renewed document is saved successfully.';

	/// en: 'The previous document will be removed after the new document is saved.'
	String get replaceBanner => 'The previous document will be removed after the new document is saved.';

	/// en: 'Both versions of this document will be kept.'
	String get keepBothBanner => 'Both versions of this document will be kept.';

	/// en: 'Renewed document saved successfully.'
	String get renewedSaved => 'Renewed document saved successfully.';

	/// en: 'The renewed document was saved, but removal of the previous document could not be completed.'
	String get previousRemovalError => 'The renewed document was saved, but removal of the previous document could not be completed.';

	/// en: 'Retry Removal'
	String get retryRemoval => 'Retry Removal';
}

// Path: documents.emptyStates
class Translations$documents$emptyStates$en {
	Translations$documents$emptyStates$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'No documents yet'
	String get noDocuments => 'No documents yet';

	/// en: 'Add your first document to start organizing your important files.'
	String get noDocumentsDescription => 'Add your first document to start organizing your important files.';

	/// en: 'No matching documents'
	String get noMatchingDocuments => 'No matching documents';

	/// en: 'Try changing your search or filters.'
	String get noMatchingDescription => 'Try changing your search or filters.';
}

// Path: documents.dialogs
class Translations$documents$dialogs$en {
	Translations$documents$dialogs$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Delete document?'
	String get deleteTitle => 'Delete document?';

	/// en: 'Are you sure you want to delete "$title"?'
	String deleteMessage({required Object title}) => 'Are you sure you want to delete "${title}"?';

	/// en: 'This action cannot be undone.'
	String get irreversibleAction => 'This action cannot be undone.';
}

// Path: documents.validation
class Translations$documents$validation$en {
	Translations$documents$validation$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Please enter a document title.'
	String get titleRequired => 'Please enter a document title.';

	/// en: 'Please select a category.'
	String get categoryRequired => 'Please select a category.';

	/// en: 'Please enter a category name.'
	String get categoryNameRequired => 'Please enter a category name.';

	/// en: 'Category name is reserved or already exists.'
	String get categoryNameConflict => 'Category name is reserved or already exists.';

	/// en: 'Please enter a different category name.'
	String get categoryNameUnchanged => 'Please enter a different category name.';

	/// en: 'Category not found.'
	String get categoryNotFound => 'Category not found.';

	/// en: 'Please select a document file.'
	String get fileRequired => 'Please select a document file.';

	/// en: 'Please select an expiry date.'
	String get expiryDateRequired => 'Please select an expiry date.';

	/// en: 'The expiry date cannot be before the issue date.'
	String get invalidExpiryDate => 'The expiry date cannot be before the issue date.';

	/// en: 'The issue date cannot be in the future.'
	String get invalidIssueDate => 'The issue date cannot be in the future.';

	/// en: 'Unsupported file format.'
	String get unsupportedFileType => 'Unsupported file format.';

	/// en: 'The file exceeds the maximum allowed size.'
	String get fileTooLarge => 'The file exceeds the maximum allowed size.';

	/// en: 'The selected file is empty.'
	String get emptyFile => 'The selected file is empty.';
}

// Path: documents.messages
class Translations$documents$messages$en {
	Translations$documents$messages$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Document saved successfully.'
	String get saved => 'Document saved successfully.';

	/// en: 'Document updated successfully.'
	String get updated => 'Document updated successfully.';

	/// en: 'Document deleted successfully.'
	String get deleted => 'Document deleted successfully.';

	/// en: 'Renewed document saved successfully.'
	String get renewed => 'Renewed document saved successfully.';
}

// Path: documents.errors
class Translations$documents$errors$en {
	Translations$documents$errors$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Unable to load documents'
	String get loadError => 'Unable to load documents';

	/// en: 'Please try reopening the Documents page.'
	String get loadErrorDescription => 'Please try reopening the Documents page.';

	/// en: 'Unable to save document. Please try again.'
	String get saveError => 'Unable to save document. Please try again.';

	/// en: 'Unable to update document. Please try again.'
	String get updateError => 'Unable to update document. Please try again.';

	/// en: 'Unable to complete deletion. Check the document list.'
	String get deleteError => 'Unable to complete deletion. Check the document list.';

	/// en: 'Unable to open document.'
	String get openError => 'Unable to open document.';

	/// en: 'Unable to select file.'
	String get filePickError => 'Unable to select file.';

	/// en: 'Unable to capture photo.'
	String get cameraError => 'Unable to capture photo.';

	/// en: 'Unable to access the selected file.'
	String get fileAccessError => 'Unable to access the selected file.';

	/// en: 'Unable to remove the selected file.'
	String get fileRemoveError => 'Unable to remove the selected file.';

	/// en: 'Unable to clean up temporary files. Please try again.'
	String get cleanupError => 'Unable to clean up temporary files. Please try again.';

	/// en: 'Unable to confirm that the document was saved. Close this form and check your document list.'
	String get saveUncertain => 'Unable to confirm that the document was saved. Close this form and check your document list.';

	/// en: 'Unable to confirm that the document was updated. Please check your document list.'
	String get updateUncertain => 'Unable to confirm that the document was updated. Please check your document list.';

	/// en: 'Something went wrong. Please try again.'
	String get generalError => 'Something went wrong. Please try again.';
}

// Path: notifications.growth
class Translations$notifications$growth$en {
	Translations$notifications$growth$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Growth reminders'
	String get channelName => 'Growth reminders';

	/// en: 'Time to check in on your habit.'
	String get habit => 'Time to check in on your habit.';

	/// en: 'Goal progress: $done of $target complete.'
	String goal({required Object done, required Object target}) => 'Goal progress: ${done} of ${target} complete.';

	/// en: 'Practice progress: $done of $target sessions complete.'
	String skill({required Object done, required Object target}) => 'Practice progress: ${done} of ${target} sessions complete.';
}

// Path: notifications.tasks
class Translations$notifications$tasks$en {
	Translations$notifications$tasks$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Task reminders'
	String get channelName => 'Task reminders';

	/// en: 'Still on today’s list. Finish it tonight or move it to another day.'
	String get endOfDay => 'Still on today’s list. Finish it tonight or move it to another day.';

	/// en: 'On your list for today. Find a time that works for you.'
	String get dateOnly => 'On your list for today. Find a time that works for you.';

	/// en: '15 minutes left. This task is due at $time.'
	String beforeDue({required Object time}) => '15 minutes left. This task is due at ${time}.';

	/// en: 'It’s $time. This task is due now.'
	String dueNow({required Object time}) => 'It’s ${time}. This task is due now.';
}

// Path: notifications.documents
class Translations$notifications$documents$en {
	Translations$notifications$documents$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Document reminders'
	String get channelName => 'Document reminders';

	/// en: 'Expires $expiry. You have one month to renew or replace it.'
	String expiry({required Object expiry}) => 'Expires ${expiry}. You have one month to renew or replace it.';

	/// en: 'Expires $expiry · 6 months left. Got a trip planned? Check your passport before you book.'
	String passportSixMonths({required Object expiry}) => 'Expires ${expiry} · 6 months left. Got a trip planned? Check your passport before you book.';

	/// en: 'Expires $expiry · 5 months left. Check which documents you’ll need to renew.'
	String passportFiveMonths({required Object expiry}) => 'Expires ${expiry} · 5 months left. Check which documents you’ll need to renew.';

	/// en: 'Expires $expiry · 4 months left. Set aside some time to get your renewal started.'
	String passportFourMonths({required Object expiry}) => 'Expires ${expiry} · 4 months left. Set aside some time to get your renewal started.';

	/// en: 'Expires $expiry · 3 months left. If you need an appointment, now’s a good time to book it.'
	String passportThreeMonths({required Object expiry}) => 'Expires ${expiry} · 3 months left. If you need an appointment, now’s a good time to book it.';

	/// en: 'Expires $expiry · 2 months left. Submit your renewal or check on it if you’ve already applied.'
	String passportTwoMonths({required Object expiry}) => 'Expires ${expiry} · 2 months left. Submit your renewal or check on it if you’ve already applied.';

	/// en: 'Expires $expiry · 1 month left. If you still need to renew, make it a priority.'
	String passportOneMonth({required Object expiry}) => 'Expires ${expiry} · 1 month left. If you still need to renew, make it a priority.';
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
			'home.todayTasks' => 'Today\'s tasks',
			'home.dailyProgress' => 'Daily progress',
			'home.progressDescription' => ({required Object completed, required Object total}) => '${completed} of ${total} tasks completed',
			'home.viewAll' => 'View all',
			'home.noTodayTasks' => 'No tasks for today',
			'home.noTodayTasksDescription' => 'Add a task to start planning your day.',
			'home.quickActions.task' => 'Task',
			'home.quickActions.goal' => 'Goal',
			'home.quickActions.document' => 'Doc',
			'navigation.home' => 'Home',
			'navigation.tasks' => 'Tasks',
			'navigation.growth' => 'Growth',
			'navigation.documents' => 'Documents',
			'theme.light' => 'Light',
			'theme.dark' => 'Dark',
			'theme.system' => 'System',
			'theme.changeTheme' => 'Change theme',
			'language.changeLanguage' => 'Change language',
			'growth.reminder' => 'Reminder',
			'growth.reminderOff' => 'Off',
			'growth.removeReminder' => 'Turn off reminder',
			'growth.logProgress' => 'Log progress',
			'growth.logPractice' => 'Log practice',
			'growth.undoProgress' => 'Undo one manual entry',
			'growth.milestones' => 'Milestones',
			'growth.linkedTasks' => 'Linked tasks',
			'growth.linkTasksHint' => 'Each completed linked task adds one to your progress.',
			'growth.noTasksToLink' => 'Create a task in Tasks to link it here.',
			'growth.taskComplete' => 'Complete',
			'growth.taskPending' => 'Pending',
			'growth.archivedTask' => 'Archived completed task',
			'growth.unavailableTask' => 'Unavailable task',
			'growth.linkedTaskCount' => ({required Object done, required Object total}) => '${done} of ${total} linked tasks complete',
			'growth.weeklyCheckIns' => ({required Object done, required Object total}) => '${done} of ${total} scheduled check-ins complete this week',
			'growth.retryLinkedTasks' => 'Retry loading linked tasks',
			'growth.streak' => ({required Object days}) => '${days}-day streak',
			'growth.weeklyCompletion' => ({required Object percent}) => '${percent} weekly completion',
			'growth.streakHint' => 'Days in a row with all scheduled habits checked off.',
			'growth.weeklyRhythm' => 'Weekly Rhythm',
			'growth.consistencyScore' => 'Consistency Score',
			'growth.consistencyHint' => 'Average daily completion across scheduled days so far this week.',
			'growth.consistencyIndex' => ({required Object percent}) => '${percent} average',
			'growth.dayProgress' => ({required Object day, required Object done, required Object total}) => '${day}: ${done} of ${total} complete',
			'growth.noScheduledHabits' => ({required Object day}) => '${day}: No habits scheduled',
			'growth.futureDay' => ({required Object day}) => '${day}: Upcoming',
			'growth.todayHabits' => 'Today\'s Habits',
			'growth.allHabits' => 'All Habits',
			'growth.addHabit' => 'New Habit',
			'growth.editHabit' => 'Edit Habit',
			'growth.reorder' => 'Reorder',
			'growth.finishReorder' => 'Done',
			'growth.emptyHabits' => 'Add a habit to start tracking your week.',
			'growth.noHabitsToday' => 'You have no habits scheduled today.',
			'growth.daily' => 'Daily',
			'growth.weekdays' => 'Monday to Friday',
			'growth.schedule' => 'Schedule',
			'growth.habitStreak' => ({required Object days}) => '${days}-day streak',
			'growth.goals' => 'Key Goals',
			'growth.newGoal' => 'New Goal',
			'growth.editGoal' => 'Edit Goal',
			'growth.emptyGoals' => 'Add a goal to track your progress.',
			'growth.skills' => 'Skills Growth',
			'growth.newSkill' => 'New Skill',
			'growth.editSkill' => 'Edit Skill',
			'growth.emptySkills' => 'Add a skill to track your practice.',
			'growth.goalProgress' => ({required Object done, required Object target}) => '${done} / ${target}',
			'growth.skillProgress' => ({required Object done, required Object target}) => '${done} / ${target} practice sessions',
			'growth.percentComplete' => ({required Object percent}) => '${percent} complete',
			'growth.target' => 'Target count',
			'growth.completed' => 'Completed count',
			'growth.targetSessions' => 'Target practice sessions',
			'growth.completedSessions' => 'Completed practice sessions',
			'growth.name' => 'Name',
			'growth.nameRequired' => 'Enter a name.',
			'growth.targetRequired' => 'Enter a whole number greater than zero.',
			'growth.completedInvalid' => 'Enter a whole number from zero to the target.',
			'growth.save' => 'Save',
			'growth.cancel' => 'Cancel',
			'growth.edit' => 'Edit',
			'growth.delete' => 'Delete',
			'growth.deleteTitle' => 'Delete this entry?',
			'growth.deleteMessage' => ({required Object name}) => '“${name}” will be removed.',
			'growth.loadFailed' => 'Growth data could not be loaded.',
			'growth.reminderItemMissing' => 'This growth item no longer exists.',
			'growth.saveFailed' => 'Your change could not be saved.',
			'growth.retry' => 'Retry',
			'growth.quote' => 'Small steps, repeated often, build lasting habits.',
			'tasks.addTask' => 'Add Task',
			'tasks.addNewTask' => 'Add New Task',
			'tasks.taskTitle' => 'Task Title',
			'tasks.taskTitleHint' => 'Enter task title...',
			'tasks.taskTitleRequired' => 'Please enter a task title',
			'tasks.searchHint' => 'Search tasks by title or tag...',
			'tasks.myTasks' => 'My Tasks',
			'tasks.taskSaved' => ({required Object title}) => 'Task "${title}" saved successfully!',
			'tasks.taskSaveError' => 'Unable to save task. Please try again.',
			'tasks.priority' => 'Priority',
			'tasks.noTasks' => 'No tasks found',
			'tasks.noTasksDescription' => 'Add a task to get started.',
			'tasks.noMatchingTasks' => 'No matching tasks',
			'tasks.noMatchingTasksDescription' => 'Try changing your filters or search.',
			'tasks.taskLoadError' => 'Unable to load tasks. Please try again.',
			'tasks.reminderTaskMissing' => 'This task no longer exists.',
			'tasks.taskUpdateError' => 'Unable to update task. Please try again.',
			'tasks.retry' => 'Retry',
			'tasks.pastDateError' => 'The due date cannot be in the past.',
			'tasks.overdue' => 'Overdue',
			'tasks.daysOverdue' => ({required Object days}) => '${days} days overdue',
			'tasks.justOverdue' => 'Just overdue',
			'tasks.oneMinuteOverdue' => '1 minute overdue',
			'tasks.minutesOverdue' => ({required Object minutes}) => '${minutes} minutes overdue',
			'tasks.oneHourOverdue' => '1 hour overdue',
			'tasks.hoursOverdue' => ({required Object hours}) => '${hours} hours overdue',
			'tasks.oneDayOverdue' => '1 day overdue',
			'tasks.priorities.low' => 'Low',
			'tasks.priorities.medium' => 'Medium',
			'tasks.priorities.high' => 'High',
			'tasks.category' => 'Category / Tags',
			'tasks.addCategory' => 'Add category',
			'tasks.categoryNameRequired' => 'Enter a category name',
			'tasks.addCategoryAction' => 'Add',
			'tasks.categoryNameConflict' => 'Category name is reserved or already exists',
			'tasks.categoryCreateError' => 'Could not add category',
			'tasks.categories.work' => 'Work',
			'tasks.categories.study' => 'Study',
			'tasks.categories.health' => 'Health',
			'tasks.categories.personal' => 'Personal',
			'tasks.categories.other' => 'Other',
			'tasks.dueDate' => 'Due Date',
			'tasks.dueTime' => 'Due Time',
			'tasks.taskDescription' => 'Task description',
			'tasks.taskDescriptionHint' => 'Enter a description (optional)',
			'tasks.editTask' => 'Edit Task',
			'tasks.saveChanges' => 'Save Changes',
			'tasks.deleteTask' => 'Delete Task',
			'tasks.deleteConfirmationTitle' => 'Delete task?',
			'tasks.deleteConfirmationMessage' => 'Are you sure you want to delete this task? This action cannot be undone.',
			'tasks.cancel' => 'Cancel',
			'tasks.delete' => 'Delete',
			'tasks.taskUpdated' => ({required Object title}) => 'Task "${title}" updated successfully!',
			'tasks.taskDeleted' => ({required Object title}) => 'Task "${title}" deleted successfully!',
			'tasks.taskDeleteError' => 'Failed to delete task. Please try again.',
			'tasks.noDueTime' => 'No time selected',
			'tasks.clearDueTime' => 'Remove time',
			'tasks.optional' => 'Optional',
			'tasks.localReminder' => 'Local Offline Reminder',
			'tasks.reminderDescription' => 'Notify 15 min prior',
			'tasks.saveTask' => 'Save Task',
			'tasks.close' => 'Close',
			'tasks.filters.title' => 'Filters',
			'tasks.filters.dueDateRange' => 'Due date range',
			'tasks.filters.selectDateRange' => 'Select date range',
			'tasks.filters.dateRangeValue' => ({required Object start, required Object end}) => '${start} – ${end}',
			'tasks.filters.clearDateRange' => 'Clear date range',
			'tasks.filters.reset' => 'Reset',
			'tasks.filters.apply' => 'Apply filters',
			'tasks.filters.today' => 'Today',
			'tasks.filters.all' => 'All',
			'tasks.filters.upcoming' => 'Upcoming',
			'tasks.filters.completed' => 'Completed',
			'tasks.filters.highPriority' => 'High Priority',
			'tasks.filters.mediumPriority' => 'Medium Priority',
			'tasks.filters.lowPriority' => 'Low Priority',
			'documents.title' => 'Documents',
			'documents.myDocuments' => 'My Documents',
			'documents.documentCount' => ({required Object count, required Object total}) => '${count} of ${total}',
			'documents.addDocument' => 'Add Document',
			'documents.addNewDocument' => 'Add New Document',
			'documents.editDocument' => 'Edit Document',
			'documents.deleteDocument' => 'Delete Document',
			'documents.renewDocument' => 'Renew Document',
			'documents.viewDocument' => 'View Document',
			'documents.documentTitle' => 'Document Title',
			'documents.documentTitleHint' => 'Enter document title...',
			'documents.documentNumber' => 'Document Number',
			'documents.documentNumberHint' => 'Enter document number (optional)',
			'documents.category' => 'Category',
			'documents.optional' => 'Optional',
			'documents.actions.add' => 'Add',
			'documents.actions.save' => 'Save',
			'documents.actions.saveDocument' => 'Save Document',
			'documents.actions.saveChanges' => 'Save Changes',
			'documents.actions.saveRenewedDocument' => 'Save Renewed Document',
			'documents.actions.cancel' => 'Cancel',
			'documents.actions.close' => 'Close',
			'documents.actions.delete' => 'Delete',
			'documents.actions.edit' => 'Edit',
			'documents.actions.view' => 'View',
			'documents.actions.renew' => 'Renew',
			'documents.actions.rename' => 'Rename',
			'documents.actions.remove' => 'Remove',
			'documents.actions.replace' => 'Replace',
			'documents.actions.done' => 'Done',
			'documents.actions.manage' => 'Manage',
			'documents.actions.retry' => 'Retry',
			'documents.actions.clearFilters' => 'Clear filters',
			'documents.actions.clearSearch' => 'Clear search',
			'documents.storage.title' => 'Document Storage',
			'documents.storage.vaultTitle' => 'Document Vault',
			'documents.storage.vaultDescription' => 'Your important documents in one place',
			'documents.storage.offlineStatus' => 'Stored locally · Available offline',
			'documents.storage.localStorage' => 'Local Storage',
			'documents.storage.storedLocally' => 'Stored locally on your device',
			'documents.storage.offlineAccess' => 'Available offline',
			'documents.storage.totalDocuments' => 'Total Documents',
			'documents.storage.storageUsed' => 'Storage Used',
			'documents.storage.files' => 'Files',
			'documents.storage.bytes' => 'B',
			'documents.storage.kilobytes' => 'KB',
			'documents.storage.megabytes' => 'MB',
			'documents.storage.gigabytes' => 'GB',
			'documents.search.hint' => 'Search documents...',
			'documents.search.description' => 'Search by title, category, file name or document number',
			'documents.filters.all' => 'All',
			'documents.filters.valid' => 'Valid',
			'documents.filters.expiring' => 'Expiring',
			'documents.filters.expired' => 'Expired',
			'documents.filters.noExpiry' => 'No Expiry',
			'documents.filters.allCategories' => 'All Categories',
			'documents.filters.categories' => 'Categories',
			'documents.categories.personal' => 'Personal',
			'documents.categories.health' => 'Health',
			'documents.categories.identity' => 'Identity',
			'documents.categories.vehicle' => 'Vehicle',
			'documents.categories.education' => 'Education',
			'documents.categories.employment' => 'Employment',
			'documents.categories.financial' => 'Financial',
			'documents.categories.legal' => 'Legal',
			'documents.categories.other' => 'Other',
			'documents.categoryManagement.title' => 'Manage Categories',
			'documents.categoryManagement.subtitle' => 'Organize your document categories',
			'documents.categoryManagement.defaultCategories' => 'Default Categories',
			'documents.categoryManagement.customCategories' => 'Custom Categories',
			'documents.categoryManagement.addCategory' => 'Add Category',
			'documents.categoryManagement.renameCategory' => 'Rename Category',
			'documents.categoryManagement.deleteCategory' => 'Delete Category',
			'documents.categoryManagement.categoryName' => 'Category Name',
			'documents.categoryManagement.categoryNameHint' => 'Enter category name...',
			'documents.categoryManagement.newCategoryName' => 'New Category Name',
			'documents.categoryManagement.currentCategoryName' => 'Current Category Name',
			'documents.categoryManagement.noCustomCategories' => 'No custom categories',
			'documents.categoryManagement.noCustomCategoriesDescription' => 'Create your own categories to organize your documents.',
			'documents.categoryManagement.defaultCategoryProtected' => 'Default categories cannot be renamed or deleted.',
			'documents.categoryManagement.documentCount' => ({required Object count}) => 'Documents: ${count}',
			'documents.categoryManagement.documentCountUnavailable' => 'Document count unavailable',
			'documents.categoryManagement.renameDescription' => 'All documents in this category will be updated automatically.',
			'documents.categoryManagement.deleteDescription' => 'Documents in deleted categories will be moved to Other.',
			'documents.categoryManagement.deleteConfirmation' => ({required Object name}) => 'Are you sure you want to delete "${name}"?',
			'documents.categoryManagement.moveDocuments' => ({required Object count}) => '${count} documents will be moved to Other.',
			'documents.categoryManagement.filesPreserved' => 'Your documents and files will not be deleted.',
			'documents.categoryManagement.categoryCreated' => 'Category created successfully.',
			'documents.categoryManagement.categoryRenamed' => 'Category renamed successfully.',
			'documents.categoryManagement.categoryDeleted' => 'Category deleted successfully.',
			'documents.categoryManagement.loadError' => 'Unable to load categories.',
			'documents.categoryManagement.createError' => 'Unable to create category.',
			'documents.categoryManagement.renameError' => 'Unable to complete category renaming.',
			'documents.categoryManagement.deleteError' => 'Unable to complete category deletion.',
			'documents.categoryManagement.operationError' => 'The operation could not be completed. Check your categories and documents.',
			'documents.categoryManagement.renameRetry' => 'Check your documents and retry using the same category name.',
			'documents.expiry.issueDate' => 'Issue Date',
			'documents.expiry.expiryDate' => 'Expiry Date',
			'documents.expiry.selectIssueDate' => 'Select issue date',
			'documents.expiry.selectExpiryDate' => 'Select expiry date',
			'documents.expiry.hasExpiry' => 'Has Expiry Date',
			'documents.expiry.hasExpiryDescription' => 'Track when this document expires',
			'documents.expiry.noExpiryDate' => 'No expiry date',
			'documents.expiry.valid' => 'Valid',
			'documents.expiry.expiringSoon' => 'Expiring Soon',
			'documents.expiry.expired' => 'Expired',
			'documents.expiry.expiresToday' => 'Expires today',
			'documents.expiry.expiresTomorrow' => 'Expires tomorrow',
			'documents.expiry.expiresInDays' => ({required Object days}) => 'Expires in ${days} days',
			'documents.expiry.expiredYesterday' => 'Expired yesterday',
			'documents.expiry.expiredDaysAgo' => ({required Object days}) => 'Expired ${days} days ago',
			'documents.expiry.expiredDocumentAlert' => 'You have an expired document',
			'documents.expiry.expiredDocumentsAlert' => ({required Object count}) => 'You have ${count} expired documents',
			'documents.expiry.alertDescription' => 'Review and renew your expired documents.',
			'documents.expiry.viewExpired' => 'View Expired Documents',
			'documents.expiry.clearDate' => 'Clear date',
			'documents.reminders.title' => 'Expiry Reminder',
			'documents.reminders.enable' => 'Enable Reminder',
			'documents.reminders.description' => 'Enable reminders for this document\'s expiry date.',
			'documents.reminders.enabled' => 'Reminder enabled',
			'documents.reminders.disabled' => 'Reminder disabled',
			'documents.reminders.notificationPending' => 'Reminder preference saved. Notifications are not yet available.',
			'documents.filePicker.title' => 'Document File',
			'documents.filePicker.uploadFile' => 'Upload Document',
			'documents.filePicker.browseFiles' => 'Browse Files',
			'documents.filePicker.capturePhoto' => 'Capture Photo',
			'documents.filePicker.replaceFile' => 'Replace File',
			'documents.filePicker.removeFile' => 'Remove File',
			'documents.filePicker.selectedFile' => 'Selected File',
			'documents.filePicker.fileSelected' => 'File selected successfully',
			'documents.filePicker.supportedFormats' => 'PDF, JPG, JPEG, PNG',
			'documents.filePicker.maximumSize' => ({required Object size}) => 'Maximum file size: ${size} MB',
			'documents.filePicker.uploadDescription' => 'Choose a file or take a photo',
			'documents.filePicker.loading' => 'Processing file...',
			'documents.filePicker.existingFile' => 'Existing File',
			'documents.filePicker.readOnlyFile' => 'The original file will remain unchanged.',
			'documents.filePicker.fileType' => 'File Type',
			'documents.filePicker.fileSize' => 'File Size',
			'documents.forms.addSubtitle' => 'Organize and keep track of your important documents.',
			'documents.forms.editSubtitle' => 'Update your document information.',
			'documents.forms.renewSubtitle' => 'Upload a renewed version of your document.',
			'documents.forms.documentDetails' => 'Document Details',
			'documents.forms.expiryDetails' => 'Expiry Details',
			'documents.forms.saving' => 'Saving...',
			'documents.forms.updating' => 'Updating...',
			'documents.forms.processing' => 'Processing...',
			'documents.renewal.title' => 'Renew Document',
			'documents.renewal.description' => 'Choose how to handle your previous document.',
			'documents.renewal.previousDocument' => 'Previous Document',
			'documents.renewal.replacePrevious' => 'Replace Previous Document',
			'documents.renewal.replaceDescription' => 'Remove the previous document after the renewed document is saved.',
			'documents.renewal.keepBoth' => 'Keep Both Documents',
			'documents.renewal.keepBothDescription' => 'Keep the previous document and save the renewed version separately.',
			'documents.renewal.recommended' => 'Recommended',
			'documents.renewal.safetyMessage' => 'Your previous document will remain available until the renewed document is saved successfully.',
			'documents.renewal.replaceBanner' => 'The previous document will be removed after the new document is saved.',
			'documents.renewal.keepBothBanner' => 'Both versions of this document will be kept.',
			'documents.renewal.renewedSaved' => 'Renewed document saved successfully.',
			'documents.renewal.previousRemovalError' => 'The renewed document was saved, but removal of the previous document could not be completed.',
			'documents.renewal.retryRemoval' => 'Retry Removal',
			'documents.emptyStates.noDocuments' => 'No documents yet',
			'documents.emptyStates.noDocumentsDescription' => 'Add your first document to start organizing your important files.',
			'documents.emptyStates.noMatchingDocuments' => 'No matching documents',
			'documents.emptyStates.noMatchingDescription' => 'Try changing your search or filters.',
			'documents.dialogs.deleteTitle' => 'Delete document?',
			'documents.dialogs.deleteMessage' => ({required Object title}) => 'Are you sure you want to delete "${title}"?',
			'documents.dialogs.irreversibleAction' => 'This action cannot be undone.',
			'documents.validation.titleRequired' => 'Please enter a document title.',
			'documents.validation.categoryRequired' => 'Please select a category.',
			'documents.validation.categoryNameRequired' => 'Please enter a category name.',
			'documents.validation.categoryNameConflict' => 'Category name is reserved or already exists.',
			'documents.validation.categoryNameUnchanged' => 'Please enter a different category name.',
			'documents.validation.categoryNotFound' => 'Category not found.',
			'documents.validation.fileRequired' => 'Please select a document file.',
			'documents.validation.expiryDateRequired' => 'Please select an expiry date.',
			'documents.validation.invalidExpiryDate' => 'The expiry date cannot be before the issue date.',
			'documents.validation.invalidIssueDate' => 'The issue date cannot be in the future.',
			'documents.validation.unsupportedFileType' => 'Unsupported file format.',
			'documents.validation.fileTooLarge' => 'The file exceeds the maximum allowed size.',
			'documents.validation.emptyFile' => 'The selected file is empty.',
			'documents.messages.saved' => 'Document saved successfully.',
			'documents.messages.updated' => 'Document updated successfully.',
			'documents.messages.deleted' => 'Document deleted successfully.',
			'documents.messages.renewed' => 'Renewed document saved successfully.',
			'documents.errors.loadError' => 'Unable to load documents',
			'documents.errors.loadErrorDescription' => 'Please try reopening the Documents page.',
			'documents.errors.saveError' => 'Unable to save document. Please try again.',
			'documents.errors.updateError' => 'Unable to update document. Please try again.',
			'documents.errors.deleteError' => 'Unable to complete deletion. Check the document list.',
			'documents.errors.openError' => 'Unable to open document.',
			'documents.errors.filePickError' => 'Unable to select file.',
			'documents.errors.cameraError' => 'Unable to capture photo.',
			'documents.errors.fileAccessError' => 'Unable to access the selected file.',
			'documents.errors.fileRemoveError' => 'Unable to remove the selected file.',
			'documents.errors.cleanupError' => 'Unable to clean up temporary files. Please try again.',
			'documents.errors.saveUncertain' => 'Unable to confirm that the document was saved. Close this form and check your document list.',
			'documents.errors.updateUncertain' => 'Unable to confirm that the document was updated. Please check your document list.',
			'documents.errors.generalError' => 'Something went wrong. Please try again.',
			'notifications.growth.channelName' => 'Growth reminders',
			'notifications.growth.habit' => 'Time to check in on your habit.',
			'notifications.growth.goal' => ({required Object done, required Object target}) => 'Goal progress: ${done} of ${target} complete.',
			'notifications.growth.skill' => ({required Object done, required Object target}) => 'Practice progress: ${done} of ${target} sessions complete.',
			'notifications.passportNamePattern' => '\\bpassports?\\b',
			'notifications.tasks.channelName' => 'Task reminders',
			'notifications.tasks.endOfDay' => 'Still on today’s list. Finish it tonight or move it to another day.',
			'notifications.tasks.dateOnly' => 'On your list for today. Find a time that works for you.',
			'notifications.tasks.beforeDue' => ({required Object time}) => '15 minutes left. This task is due at ${time}.',
			'notifications.tasks.dueNow' => ({required Object time}) => 'It’s ${time}. This task is due now.',
			'notifications.documents.channelName' => 'Document reminders',
			'notifications.documents.expiry' => ({required Object expiry}) => 'Expires ${expiry}. You have one month to renew or replace it.',
			'notifications.documents.passportSixMonths' => ({required Object expiry}) => 'Expires ${expiry} · 6 months left. Got a trip planned? Check your passport before you book.',
			'notifications.documents.passportFiveMonths' => ({required Object expiry}) => 'Expires ${expiry} · 5 months left. Check which documents you’ll need to renew.',
			'notifications.documents.passportFourMonths' => ({required Object expiry}) => 'Expires ${expiry} · 4 months left. Set aside some time to get your renewal started.',
			'notifications.documents.passportThreeMonths' => ({required Object expiry}) => 'Expires ${expiry} · 3 months left. If you need an appointment, now’s a good time to book it.',
			'notifications.documents.passportTwoMonths' => ({required Object expiry}) => 'Expires ${expiry} · 2 months left. Submit your renewal or check on it if you’ve already applied.',
			'notifications.documents.passportOneMonth' => ({required Object expiry}) => 'Expires ${expiry} · 1 month left. If you still need to renew, make it a priority.',
			_ => null,
		};
	}
}
