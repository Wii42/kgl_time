import 'package:flutter/foundation.dart';
import 'package:kgl_time/data_model/work_category.dart';
import 'package:kgl_time/persistent_storage/persistent_storage_interface.dart';
import 'package:kgl_time/persistent_storage/persistent_storage_service.dart';

class WorkCategories extends ChangeNotifier {
  final Table<WorkCategory> storedEntries = PersistentStorageService.instance.workCategories;
  late final List<WorkCategory> _entries;

  WorkCategories(List<WorkCategory> entriesList) {
    _entries = List.of(entriesList);
    _entries.sort((a, b) => a.listIndex.compareTo(b.listIndex));
    notifyListeners();
  }

  List<WorkCategory> get entries => List.unmodifiable(_entries);

  Future<void> add(WorkCategory entry, {int? index}) {
    if (index != null) {
      _entries.insert(index, entry);
      _recalculateListIndices();
    } else {
      entry.listIndex = _entries.length;
      _entries.add(entry);
    }
    notifyListeners();
    return index != null ? storedEntries.saveEntries(_entries) : storedEntries.addEntry(entry);
  }

  Future<void> remove(WorkCategory entry) {
    _entries.remove(entry);
    notifyListeners();
    return storedEntries.deleteEntry(entry);
  }

  Future<void> updateEntry(WorkCategory workEntry, WorkCategory newEntry) {
    int index = _entries.indexOf(workEntry);
    _entries[index] = newEntry;
    notifyListeners();
    return storedEntries.updateEntry(newEntry, workEntry);
  }

  /// Moves a category to its final index after removal from [oldIndex].
  Future<void> reorder(int oldIndex, int newIndex) {
    _reorderEntries(oldIndex, newIndex);
    _recalculateListIndices();
    notifyListeners();
    return storedEntries.saveEntries(_entries);
  }

  void _reorderEntries(int oldIndex, int newIndex) {
    WorkCategory entry = _entries.removeAt(oldIndex);
    _entries.insert(newIndex, entry);
  }

  void _recalculateListIndices() {
    for (int i = 0; i < _entries.length; i++) {
      _entries[i].listIndex = i;
    }
  }

  /// Loads categories already committed to storage, preserving their saved positions.
  void loadEntries(List<WorkCategory> workCategories) {
    final List<WorkCategory> loaded = List<WorkCategory>.of(workCategories);
    loaded.sort((WorkCategory a, WorkCategory b) => a.listIndex.compareTo(b.listIndex));
    _entries.clear();
    _entries.addAll(loaded);
    notifyListeners();
  }
}
