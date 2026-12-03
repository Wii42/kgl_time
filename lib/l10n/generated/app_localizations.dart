import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('de', 'AT'),
    Locale('de', 'CH'),
    Locale('en'),
  ];

  /// No description provided for @allEntries.
  ///
  /// In en, this message translates to:
  /// **'All entries'**
  String get allEntries;

  /// No description provided for @newEntry.
  ///
  /// In en, this message translates to:
  /// **'New entry'**
  String get newEntry;

  /// No description provided for @editEntry.
  ///
  /// In en, this message translates to:
  /// **'Edit entry'**
  String get editEntry;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @settingsDataSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get settingsDataSectionTitle;

  /// No description provided for @settingsExportImport.
  ///
  /// In en, this message translates to:
  /// **'Export / Import'**
  String get settingsExportImport;

  /// No description provided for @aboutCopyrightAndLicense.
  ///
  /// In en, this message translates to:
  /// **'Copyright © 2024–2026 Lukas Künzi.\nLicensed under GNU GPL version 3 or later.'**
  String get aboutCopyrightAndLicense;

  /// No description provided for @aboutSourceCode.
  ///
  /// In en, this message translates to:
  /// **'source code'**
  String get aboutSourceCode;

  /// No description provided for @aboutAppLicense.
  ///
  /// In en, this message translates to:
  /// **'app license'**
  String get aboutAppLicense;

  /// No description provided for @aboutViewLicenses.
  ///
  /// In en, this message translates to:
  /// **'View licenses'**
  String get aboutViewLicenses;

  /// No description provided for @aboutClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get aboutClose;

  /// Sentence parts around the source code and app license links. Preserve spaces. Order: prefix, source code link, separator, license link, suffix.
  ///
  /// In en, this message translates to:
  /// **'The '**
  String get aboutProjectLinksPrefix;

  /// No description provided for @aboutProjectLinksSeparator.
  ///
  /// In en, this message translates to:
  /// **' and '**
  String get aboutProjectLinksSeparator;

  /// No description provided for @aboutProjectLinksSuffix.
  ///
  /// In en, this message translates to:
  /// **' are available on GitHub.'**
  String get aboutProjectLinksSuffix;

  /// No description provided for @gettingStarted.
  ///
  /// In en, this message translates to:
  /// **'Getting started'**
  String get gettingStarted;

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to KGL Time'**
  String get welcomeTitle;

  /// No description provided for @welcomeDismiss.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get welcomeDismiss;

  /// No description provided for @welcomeTrackTimeTitle.
  ///
  /// In en, this message translates to:
  /// **'Track your time'**
  String get welcomeTrackTimeTitle;

  /// No description provided for @welcomeTrackTimeDescription.
  ///
  /// In en, this message translates to:
  /// **'Start a timer on Home or add an entry manually.'**
  String get welcomeTrackTimeDescription;

  /// No description provided for @welcomeCategoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Create categories'**
  String get welcomeCategoriesTitle;

  /// No description provided for @welcomeCategoriesDescription.
  ///
  /// In en, this message translates to:
  /// **'Create your categories in Settings → Edit categories.'**
  String get welcomeCategoriesDescription;

  /// No description provided for @welcomeBackupsTitle.
  ///
  /// In en, this message translates to:
  /// **'Back up your work'**
  String get welcomeBackupsTitle;

  /// No description provided for @welcomeBackupsDescription.
  ///
  /// In en, this message translates to:
  /// **'Entries are saved locally. Create and restore backups in Settings → Export / Import.'**
  String get welcomeBackupsDescription;

  /// No description provided for @whatsNew.
  ///
  /// In en, this message translates to:
  /// **'What\'s new'**
  String get whatsNew;

  /// No description provided for @whatsNewDismiss.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get whatsNewDismiss;

  /// No description provided for @whatsNewReleaseNotes.
  ///
  /// In en, this message translates to:
  /// **'Release notes'**
  String get whatsNewReleaseNotes;

  /// No description provided for @whatsNewNoHighlights.
  ///
  /// In en, this message translates to:
  /// **'No recent highlights. See the release notes for all changes.'**
  String get whatsNewNoHighlights;

  /// No description provided for @highlightJsonBackupsTitle.
  ///
  /// In en, this message translates to:
  /// **'Backups for your work'**
  String get highlightJsonBackupsTitle;

  /// No description provided for @highlightJsonBackupsDescription.
  ///
  /// In en, this message translates to:
  /// **'You can now back up and restore your entries and categories in Settings → Export / Import.'**
  String get highlightJsonBackupsDescription;

  /// No description provided for @groupBy.
  ///
  /// In en, this message translates to:
  /// **'Group by'**
  String get groupBy;

  /// No description provided for @groupByDay.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get groupByDay;

  /// No description provided for @groupByWeek.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get groupByWeek;

  /// No description provided for @groupByMonth.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get groupByMonth;

  /// No description provided for @calendarWeek.
  ///
  /// In en, this message translates to:
  /// **'Calendar week'**
  String get calendarWeek;

  /// No description provided for @hours.
  ///
  /// In en, this message translates to:
  /// **'Hours'**
  String get hours;

  /// No description provided for @minutes.
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get minutes;

  /// No description provided for @noInputError.
  ///
  /// In en, this message translates to:
  /// **'Please enter a duration.\nOnly digits are allowed.'**
  String get noInputError;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @entrySaved.
  ///
  /// In en, this message translates to:
  /// **'Entry saved'**
  String get entrySaved;

  /// No description provided for @unexpectedError.
  ///
  /// In en, this message translates to:
  /// **'Unexpected error'**
  String get unexpectedError;

  /// No description provided for @inputTooLargeOrNanException.
  ///
  /// In en, this message translates to:
  /// **'The entered value is too large or not a whole number.'**
  String get inputTooLargeOrNanException;

  /// No description provided for @inputTooLargeException.
  ///
  /// In en, this message translates to:
  /// **'The entered value is too large.'**
  String get inputTooLargeException;

  /// No description provided for @inputSumTooLargeException.
  ///
  /// In en, this message translates to:
  /// **'The sum of the two values is too large.'**
  String get inputSumTooLargeException;

  /// No description provided for @inputInvalidException.
  ///
  /// In en, this message translates to:
  /// **'The entered value is invalid.'**
  String get inputInvalidException;

  /// No description provided for @createNewEntry.
  ///
  /// In en, this message translates to:
  /// **'Create new entry'**
  String get createNewEntry;

  /// No description provided for @recentEntries.
  ///
  /// In en, this message translates to:
  /// **'Recent entries'**
  String get recentEntries;

  /// No description provided for @showAllEntries.
  ///
  /// In en, this message translates to:
  /// **'Show all entries'**
  String get showAllEntries;

  /// No description provided for @noExistingEntries.
  ///
  /// In en, this message translates to:
  /// **'No existing entries yet'**
  String get noExistingEntries;

  /// No description provided for @createFirstEntryHint.
  ///
  /// In en, this message translates to:
  /// **'Create your first entry on Home to see it here.'**
  String get createFirstEntryHint;

  /// No description provided for @homeFirstEntryHint.
  ///
  /// In en, this message translates to:
  /// **'Create an entry or start tracking your time using the controls above.'**
  String get homeFirstEntryHint;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @currentWeek.
  ///
  /// In en, this message translates to:
  /// **'Current week'**
  String get currentWeek;

  /// No description provided for @currentMonth.
  ///
  /// In en, this message translates to:
  /// **'Current month'**
  String get currentMonth;

  /// No description provided for @systemBrightness.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get systemBrightness;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get darkMode;

  /// No description provided for @lightMode.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get lightMode;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @aboutSection.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get aboutSection;

  /// No description provided for @categories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categories;

  /// No description provided for @defaultCategoryPlanning.
  ///
  /// In en, this message translates to:
  /// **'Planning'**
  String get defaultCategoryPlanning;

  /// No description provided for @defaultCategoryMeetings.
  ///
  /// In en, this message translates to:
  /// **'Meetings'**
  String get defaultCategoryMeetings;

  /// No description provided for @defaultCategoryAdministration.
  ///
  /// In en, this message translates to:
  /// **'Administration'**
  String get defaultCategoryAdministration;

  /// No description provided for @deleteCategoryConfirmationDialog.
  ///
  /// In en, this message translates to:
  /// **'Do you really want to delete the category {category}?\n\nEntries assigned to this category will not be changed.'**
  String deleteCategoryConfirmationDialog(Object category);

  /// No description provided for @noExistingCategories.
  ///
  /// In en, this message translates to:
  /// **'No existing categories yet'**
  String get noExistingCategories;

  /// No description provided for @addNewCategory.
  ///
  /// In en, this message translates to:
  /// **'Add new category'**
  String get addNewCategory;

  /// No description provided for @editCategory.
  ///
  /// In en, this message translates to:
  /// **'Edit category'**
  String get editCategory;

  /// No description provided for @editCategories.
  ///
  /// In en, this message translates to:
  /// **'Edit categories'**
  String get editCategories;

  /// No description provided for @emptyCategoryNameError.
  ///
  /// In en, this message translates to:
  /// **'Please enter a name.'**
  String get emptyCategoryNameError;

  /// No description provided for @categorySaveFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t save category changes'**
  String get categorySaveFailedTitle;

  /// No description provided for @categorySaveFailedMessage.
  ///
  /// In en, this message translates to:
  /// **'Some changes may not have been saved. Restart the app to reload your saved data. Please report this error to the developer using Contact in Settings.'**
  String get categorySaveFailedMessage;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @contact.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get contact;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacyPolicy;

  /// No description provided for @privacyPolicyUrlFragment.
  ///
  /// In en, this message translates to:
  /// **'privacy-policy-for-kgl-time'**
  String get privacyPolicyUrlFragment;

  /// No description provided for @confirmDelete.
  ///
  /// In en, this message translates to:
  /// **'Confirm delete'**
  String get confirmDelete;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @confirmDeleteDialog.
  ///
  /// In en, this message translates to:
  /// **'Do you really want to delete the entry?\nThe entry will be moved to the trash bin and can be restored there for 30 days.'**
  String get confirmDeleteDialog;

  /// No description provided for @selectCategory.
  ///
  /// In en, this message translates to:
  /// **'Select category'**
  String get selectCategory;

  /// No description provided for @runningForDuration.
  ///
  /// In en, this message translates to:
  /// **'running for {duration}'**
  String runningForDuration(Object duration);

  /// No description provided for @trackTime.
  ///
  /// In en, this message translates to:
  /// **'Track time'**
  String get trackTime;

  /// No description provided for @start.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get start;

  /// No description provided for @stop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stop;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @openTrashBin.
  ///
  /// In en, this message translates to:
  /// **'Open trash bin'**
  String get openTrashBin;

  /// No description provided for @restoreEntry.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get restoreEntry;

  /// No description provided for @trashBin.
  ///
  /// In en, this message translates to:
  /// **'Trash bin'**
  String get trashBin;

  /// No description provided for @noMatchingEntries.
  ///
  /// In en, this message translates to:
  /// **'No matching entries found'**
  String get noMatchingEntries;

  /// No description provided for @adjustCategoryFilterHint.
  ///
  /// In en, this message translates to:
  /// **'Try selecting more categories or include entries without a category.'**
  String get adjustCategoryFilterHint;

  /// No description provided for @trashBinEmpty.
  ///
  /// In en, this message translates to:
  /// **'The trash bin is empty'**
  String get trashBinEmpty;

  /// No description provided for @trashBinHint.
  ///
  /// In en, this message translates to:
  /// **'Deleted entries appear here. You can restore them for up to 30 days after deletion.'**
  String get trashBinHint;

  /// No description provided for @exportImportEntries.
  ///
  /// In en, this message translates to:
  /// **'Export/import entries'**
  String get exportImportEntries;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @saveLocally.
  ///
  /// In en, this message translates to:
  /// **'Save locally'**
  String get saveLocally;

  /// No description provided for @savingNotSupported.
  ///
  /// In en, this message translates to:
  /// **'Saving files is not supported on this platform.'**
  String get savingNotSupported;

  /// No description provided for @sharingNotSupported.
  ///
  /// In en, this message translates to:
  /// **'Sharing files is not supported on this platform.'**
  String get sharingNotSupported;

  /// No description provided for @importingNotSupported.
  ///
  /// In en, this message translates to:
  /// **'Importing files is not supported on this platform.'**
  String get importingNotSupported;

  /// No description provided for @workingTime.
  ///
  /// In en, this message translates to:
  /// **'Working time'**
  String get workingTime;

  /// No description provided for @fromTo.
  ///
  /// In en, this message translates to:
  /// **'From–to'**
  String get fromTo;

  /// No description provided for @fileSavedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'File saved successfully'**
  String get fileSavedSuccessfully;

  /// No description provided for @failedToSaveFile.
  ///
  /// In en, this message translates to:
  /// **'Failed to save file'**
  String get failedToSaveFile;

  /// No description provided for @fileSharedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'File shared successfully'**
  String get fileSharedSuccessfully;

  /// No description provided for @failedToShareFile.
  ///
  /// In en, this message translates to:
  /// **'Failed to share file'**
  String get failedToShareFile;

  /// No description provided for @exportTable.
  ///
  /// In en, this message translates to:
  /// **'Export entries as a table'**
  String get exportTable;

  /// No description provided for @exportBackup.
  ///
  /// In en, this message translates to:
  /// **'Create and export a backup'**
  String get exportBackup;

  /// No description provided for @exportCsvExplanation.
  ///
  /// In en, this message translates to:
  /// **'Exports all entries as a CSV table. This file can be opened in spreadsheet programs such as Excel or Google Sheets. Exported tables cannot be used to restore your data.'**
  String get exportCsvExplanation;

  /// No description provided for @exportJsonExplanation.
  ///
  /// In en, this message translates to:
  /// **'Creates a backup of all entries, including the trash, and categories, for restoring data or transferring it to another device. Settings and running tracker sessions are not included.'**
  String get exportJsonExplanation;

  /// No description provided for @importBackup.
  ///
  /// In en, this message translates to:
  /// **'Import backup'**
  String get importBackup;

  /// No description provided for @importBackupExplanation.
  ///
  /// In en, this message translates to:
  /// **'Import a backup to restore your entries and categories. This replaces all existing entries and categories, including the trash.'**
  String get importBackupExplanation;

  /// Button label confirming replacement of existing work entries and categories with an imported backup.
  ///
  /// In en, this message translates to:
  /// **'Replace data'**
  String get replaceData;

  /// Title of the dialog asking the user to confirm replacing current work data with an imported backup.
  ///
  /// In en, this message translates to:
  /// **'Import backup and replace existing entries'**
  String get importReplaceDialogTitle;

  /// No description provided for @importSuccess.
  ///
  /// In en, this message translates to:
  /// **'Import successful'**
  String get importSuccess;

  /// No description provided for @importFailed.
  ///
  /// In en, this message translates to:
  /// **'Import failed'**
  String get importFailed;

  /// No description provided for @invalidBackupData.
  ///
  /// In en, this message translates to:
  /// **'This backup contains invalid data and cannot be imported.'**
  String get invalidBackupData;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @undoImportTitle.
  ///
  /// In en, this message translates to:
  /// **'Undo backup import?'**
  String get undoImportTitle;

  /// No description provided for @undoImportChangesWarning.
  ///
  /// In en, this message translates to:
  /// **'This will restore the data from before the import. Changes made since the import will be lost.'**
  String get undoImportChangesWarning;

  /// No description provided for @undoImportFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to undo the backup import'**
  String get undoImportFailed;

  /// No description provided for @undoImportSuccess.
  ///
  /// In en, this message translates to:
  /// **'Backup import undone'**
  String get undoImportSuccess;

  /// No description provided for @importCancelsTrackerWarning.
  ///
  /// In en, this message translates to:
  /// **'Importing this backup will cancel the current time tracker without saving the tracked time.'**
  String get importCancelsTrackerWarning;

  /// No description provided for @undoImportCancelsTrackerWarning.
  ///
  /// In en, this message translates to:
  /// **'Undoing this import will cancel the current time tracker without saving the tracked time.'**
  String get undoImportCancelsTrackerWarning;

  /// No description provided for @dateOfBackup.
  ///
  /// In en, this message translates to:
  /// **'Date of backup: {date}'**
  String dateOfBackup(Object date);

  /// Backup preview showing the number of entries and categories, with singular and plural forms.
  ///
  /// In en, this message translates to:
  /// **'{nrOfEntries, plural, =1{1 entry} other{{nrOfEntries} entries}}, {nrOfCategories, plural, =1{1 category} other{{nrOfCategories} categories}}'**
  String nrOfEntriesAndCategories(int nrOfCategories, int nrOfEntries);

  /// No description provided for @unsupportedBackupFormatTitle.
  ///
  /// In en, this message translates to:
  /// **'Unsupported backup format'**
  String get unsupportedBackupFormatTitle;

  /// No description provided for @unsupportedBackupFormat.
  ///
  /// In en, this message translates to:
  /// **'This backup format is not supported and cannot be imported. If it was created with a newer app version, update the app first.'**
  String get unsupportedBackupFormat;

  /// No description provided for @importReplaceConfirmationDialog.
  ///
  /// In en, this message translates to:
  /// **'This will replace all existing entries and categories, including the trash. You can undo this only while the confirmation message at the bottom of the screen is visible.'**
  String get importReplaceConfirmationDialog;

  /// No description provided for @withoutCategory.
  ///
  /// In en, this message translates to:
  /// **'Without category'**
  String get withoutCategory;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'de':
      {
        switch (locale.countryCode) {
          case 'AT':
            return AppLocalizationsDeAt();
          case 'CH':
            return AppLocalizationsDeCh();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
