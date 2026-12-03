// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get allEntries => 'Alle Einträge';

  @override
  String get newEntry => 'Neuer Eintrag';

  @override
  String get editEntry => 'Eintrag bearbeiten';

  @override
  String get settings => 'Einstellungen';

  @override
  String get settingsDataSectionTitle => 'Daten';

  @override
  String get settingsExportImport => 'Export / Import';

  @override
  String get aboutCopyrightAndLicense =>
      'Copyright © 2024–2026 Lukas Künzi.\nLizenziert unter der GNU GPL, Version 3 oder neuer.';

  @override
  String get aboutSourceCode => 'Quellcode';

  @override
  String get aboutAppLicense => 'App-Lizenz';

  @override
  String get aboutViewLicenses => 'Lizenzen anzeigen';

  @override
  String get aboutClose => 'Schließen';

  @override
  String get aboutProjectLinksPrefix => 'Der ';

  @override
  String get aboutProjectLinksSeparator => ' und die ';

  @override
  String get aboutProjectLinksSuffix => ' sind auf GitHub verfügbar.';

  @override
  String get gettingStarted => 'Erste Schritte';

  @override
  String get welcomeTitle => 'Willkommen bei KGL Time';

  @override
  String get welcomeDismiss => 'Los geht’s';

  @override
  String get welcomeTrackTimeTitle => 'Arbeitszeit erfassen';

  @override
  String get welcomeTrackTimeDescription =>
      'Starte die Zeiterfassung auf der Startseite oder füge einen Eintrag manuell hinzu.';

  @override
  String get welcomeCategoriesTitle => 'Kategorien erfassen';

  @override
  String get welcomeCategoriesDescription =>
      'Erstelle deine Kategorien unter Einstellungen → Kategorien bearbeiten.';

  @override
  String get welcomeBackupsTitle => 'Arbeitsdaten sichern';

  @override
  String get welcomeBackupsDescription =>
      'Einträge werden lokal gespeichert. Backups kannst du unter Einstellungen → Export / Import erstellen und wiederherstellen.';

  @override
  String get whatsNew => 'Was ist neu?';

  @override
  String get whatsNewDismiss => 'Verstanden';

  @override
  String get whatsNewReleaseNotes => 'Versionshinweise';

  @override
  String get whatsNewNoHighlights =>
      'Keine aktuellen Neuigkeiten. Alle Änderungen findest du in den Versionshinweisen.';

  @override
  String get highlightJsonBackupsTitle => 'Backups für deine Arbeitsdaten';

  @override
  String get highlightJsonBackupsDescription =>
      'Du kannst deine Einträge und Kategorien jetzt sichern und wiederherstellen – unter Einstellungen → Export / Import.';

  @override
  String get groupBy => 'Gruppieren nach';

  @override
  String get groupByDay => 'Tag';

  @override
  String get groupByWeek => 'Woche';

  @override
  String get groupByMonth => 'Monat';

  @override
  String get calendarWeek => 'Kalenderwoche';

  @override
  String get hours => 'Stunden';

  @override
  String get minutes => 'Minuten';

  @override
  String get noInputError => 'Bitte gib eine Dauer ein.\nNur Ziffern sind erlaubt.';

  @override
  String get description => 'Beschreibung';

  @override
  String get date => 'Datum';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get save => 'Speichern';

  @override
  String get entrySaved => 'Eintrag gespeichert';

  @override
  String get unexpectedError => 'Unerwarteter Fehler';

  @override
  String get inputTooLargeOrNanException =>
      'Der eingegebene Wert ist zu groß oder keine ganze Zahl.';

  @override
  String get inputTooLargeException => 'Der eingegebene Wert ist zu groß.';

  @override
  String get inputSumTooLargeException => 'Die Summe der beiden Werte ist zu groß.';

  @override
  String get inputInvalidException => 'Der eingegebene Wert ist ungültig.';

  @override
  String get createNewEntry => 'Neuen Eintrag erfassen';

  @override
  String get recentEntries => 'Letzte Einträge';

  @override
  String get showAllEntries => 'Alle Einträge anzeigen';

  @override
  String get noExistingEntries => 'Noch keine Einträge vorhanden';

  @override
  String get createFirstEntryHint =>
      'Erfasse deinen ersten Eintrag auf der Startseite, um ihn hier zu sehen.';

  @override
  String get homeFirstEntryHint =>
      'Erfasse einen Eintrag oder starte die Zeiterfassung mit den Optionen oben.';

  @override
  String get today => 'Heute';

  @override
  String get currentWeek => 'Aktuelle Woche';

  @override
  String get currentMonth => 'Aktueller Monat';

  @override
  String get systemBrightness => 'System';

  @override
  String get darkMode => 'Dunkel';

  @override
  String get lightMode => 'Hell';

  @override
  String get appearance => 'Darstellung';

  @override
  String get theme => 'Design';

  @override
  String get aboutSection => 'Über die App';

  @override
  String get categories => 'Kategorien';

  @override
  String get defaultCategoryPlanning => 'Planung';

  @override
  String get defaultCategoryMeetings => 'Besprechungen';

  @override
  String get defaultCategoryAdministration => 'Verwaltung';

  @override
  String deleteCategoryConfirmationDialog(Object category) {
    return 'Möchtest du die Kategorie $category wirklich löschen?\n\nEinträge, die dieser Kategorie zugeordnet sind, werden nicht verändert.';
  }

  @override
  String get noExistingCategories => 'Noch keine Kategorien vorhanden';

  @override
  String get addNewCategory => 'Neue Kategorie hinzufügen';

  @override
  String get editCategory => 'Kategorie bearbeiten';

  @override
  String get editCategories => 'Kategorien bearbeiten';

  @override
  String get emptyCategoryNameError => 'Bitte gib einen Namen ein.';

  @override
  String get categorySaveFailedTitle => 'Kategorieänderungen konnten nicht gespeichert werden';

  @override
  String get categorySaveFailedMessage =>
      'Einige Änderungen wurden möglicherweise nicht gespeichert. Starte die App neu, um deine gespeicherten Daten erneut zu laden. Bitte melde diesen Fehler über Kontakt in den Einstellungen an den Entwickler.';

  @override
  String get category => 'Kategorie';

  @override
  String get add => 'Hinzufügen';

  @override
  String get contact => 'Kontakt';

  @override
  String get privacyPolicy => 'Datenschutzrichtlinie';

  @override
  String get privacyPolicyUrlFragment => 'datenschutzrichtlinie-für-kgl-time';

  @override
  String get confirmDelete => 'Löschen bestätigen';

  @override
  String get delete => 'Löschen';

  @override
  String get confirmDeleteDialog =>
      'Möchtest du den Eintrag wirklich löschen?\nDer Eintrag wird in den Papierkorb verschoben und kann dort 30 Tage lang wiederhergestellt werden.';

  @override
  String get selectCategory => 'Kategorie wählen';

  @override
  String runningForDuration(Object duration) {
    return 'läuft seit $duration';
  }

  @override
  String get trackTime => 'Zeit erfassen';

  @override
  String get start => 'Start';

  @override
  String get stop => 'Stopp';

  @override
  String get home => 'Startseite';

  @override
  String get openTrashBin => 'Papierkorb öffnen';

  @override
  String get restoreEntry => 'Wiederherstellen';

  @override
  String get trashBin => 'Papierkorb';

  @override
  String get noMatchingEntries => 'Keine passenden Einträge gefunden';

  @override
  String get adjustCategoryFilterHint =>
      'Wähle weitere Kategorien aus oder zeige auch Einträge ohne Kategorie an.';

  @override
  String get trashBinEmpty => 'Der Papierkorb ist leer';

  @override
  String get trashBinHint =>
      'Gelöschte Einträge erscheinen hier. Du kannst sie bis zu 30 Tage nach dem Löschen wiederherstellen.';

  @override
  String get exportImportEntries => 'Einträge exportieren/importieren';

  @override
  String get share => 'Teilen';

  @override
  String get saveLocally => 'Lokal speichern';

  @override
  String get savingNotSupported =>
      'Das Speichern von Dateien wird auf dieser Plattform nicht unterstützt.';

  @override
  String get sharingNotSupported =>
      'Das Teilen von Dateien wird auf dieser Plattform nicht unterstützt.';

  @override
  String get importingNotSupported =>
      'Das Importieren von Dateien wird auf dieser Plattform nicht unterstützt.';

  @override
  String get workingTime => 'Arbeitszeit';

  @override
  String get fromTo => 'Von–bis';

  @override
  String get fileSavedSuccessfully => 'Datei erfolgreich gespeichert';

  @override
  String get failedToSaveFile => 'Speichern der Datei fehlgeschlagen';

  @override
  String get fileSharedSuccessfully => 'Datei erfolgreich geteilt';

  @override
  String get failedToShareFile => 'Teilen der Datei fehlgeschlagen';

  @override
  String get exportTable => 'Einträge als Tabelle exportieren';

  @override
  String get exportBackup => 'Backup erstellen und exportieren';

  @override
  String get exportCsvExplanation =>
      'Exportiert alle Einträge als CSV-Tabelle. Diese Datei kann in Tabellenkalkulationsprogrammen wie Excel oder Google Sheets geöffnet werden. Exportierte Tabellen können nicht zur Wiederherstellung deiner Daten verwendet werden.';

  @override
  String get exportJsonExplanation =>
      'Erstellt ein Backup aller Einträge einschließlich Papierkorb und Kategorien, um Daten wiederherzustellen oder auf ein anderes Gerät zu übertragen. Einstellungen und eine laufende Zeiterfassung sind nicht enthalten.';

  @override
  String get importBackup => 'Backup importieren';

  @override
  String get importBackupExplanation =>
      'Importiere ein Backup, um deine Einträge und Kategorien wiederherzustellen. Dabei werden alle vorhandenen Einträge und Kategorien einschließlich Papierkorb ersetzt.';

  @override
  String get replaceData => 'Daten ersetzen';

  @override
  String get importReplaceDialogTitle => 'Backup importieren und vorhandene Einträge ersetzen';

  @override
  String get importSuccess => 'Import erfolgreich';

  @override
  String get importFailed => 'Import fehlgeschlagen';

  @override
  String get invalidBackupData =>
      'Dieses Backup enthält ungültige Daten und kann nicht importiert werden.';

  @override
  String get undo => 'Rückgängig';

  @override
  String get undoImportTitle => 'Backup-Import rückgängig machen?';

  @override
  String get undoImportChangesWarning =>
      'Dadurch werden die Daten vor dem Import wiederhergestellt. Änderungen seit dem Import gehen verloren.';

  @override
  String get undoImportFailed => 'Der Backup-Import konnte nicht rückgängig gemacht werden';

  @override
  String get undoImportSuccess => 'Backup-Import rückgängig gemacht';

  @override
  String get importCancelsTrackerWarning =>
      'Beim Importieren dieses Backups wird die laufende Zeiterfassung abgebrochen, ohne die erfasste Zeit zu speichern.';

  @override
  String get undoImportCancelsTrackerWarning =>
      'Beim Rückgängigmachen dieses Imports wird die laufende Zeiterfassung abgebrochen, ohne die erfasste Zeit zu speichern.';

  @override
  String dateOfBackup(Object date) {
    return 'Datum des Backups: $date';
  }

  @override
  String nrOfEntriesAndCategories(int nrOfCategories, int nrOfEntries) {
    String _temp0 = intl.Intl.pluralLogic(
      nrOfEntries,
      locale: localeName,
      other: '$nrOfEntries Einträge',
      one: '1 Eintrag',
    );
    String _temp1 = intl.Intl.pluralLogic(
      nrOfCategories,
      locale: localeName,
      other: '$nrOfCategories Kategorien',
      one: '1 Kategorie',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String get unsupportedBackupFormatTitle => 'Nicht unterstütztes Backup-Format';

  @override
  String get unsupportedBackupFormat =>
      'Dieses Backup-Format wird nicht unterstützt und kann nicht importiert werden. Falls es mit einer neueren App-Version erstellt wurde, aktualisiere zuerst die App.';

  @override
  String get importReplaceConfirmationDialog =>
      'Alle vorhandenen Einträge und Kategorien einschließlich Papierkorb werden ersetzt. Du kannst dies nur rückgängig machen, solange die Bestätigungsmeldung am unteren Bildschirmrand sichtbar ist.';

  @override
  String get withoutCategory => 'Ohne Kategorie';
}

/// The translations for German, as used in Austria (`de_AT`).
class AppLocalizationsDeAt extends AppLocalizationsDe {
  AppLocalizationsDeAt() : super('de_AT');
}

/// The translations for German, as used in Switzerland (`de_CH`).
class AppLocalizationsDeCh extends AppLocalizationsDe {
  AppLocalizationsDeCh() : super('de_CH');

  @override
  String get aboutClose => 'Schliessen';

  @override
  String get inputTooLargeOrNanException =>
      'Der eingegebene Wert ist zu gross oder keine ganze Zahl.';

  @override
  String get inputTooLargeException => 'Der eingegebene Wert ist zu gross.';

  @override
  String get inputSumTooLargeException => 'Die Summe der beiden Werte ist zu gross.';

  @override
  String get stop => 'Stop';

  @override
  String get exportJsonExplanation =>
      'Erstellt ein Backup aller Einträge einschliesslich Papierkorb und Kategorien, um Daten wiederherzustellen oder auf ein anderes Gerät zu übertragen. Einstellungen und eine laufende Zeiterfassung sind nicht enthalten.';

  @override
  String get importBackupExplanation =>
      'Importiere ein Backup, um deine Einträge und Kategorien wiederherzustellen. Dabei werden alle vorhandenen Einträge und Kategorien einschliesslich Papierkorb ersetzt.';

  @override
  String get importReplaceConfirmationDialog =>
      'Alle vorhandenen Einträge und Kategorien einschliesslich Papierkorb werden ersetzt. Du kannst dies nur rückgängig machen, solange die Bestätigungsmeldung am unteren Bildschirmrand sichtbar ist.';
}
