import 'dart:async';
import 'dart:developer';

import 'package:clock/clock.dart';
import 'package:flutter/foundation.dart' show AsyncCallback;
import 'package:kgl_time/data_model/value.dart';
import 'package:kgl_time/l10n/generated/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../data_model/work_categories.dart';
import '../../data_model/work_category.dart';
import '../../data_model/work_entries.dart';
import '../../data_model/work_entry.dart';
import '../delete_dialog.dart';

class EditCategoriesWidget extends StatelessWidget {
  const EditCategoriesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    AppLocalizations? loc = AppLocalizations.of(context);
    return Consumer<WorkCategories>(
      builder: (context, categories, _) {
        TextTheme textTheme = Theme.of(context).textTheme;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                loc?.categories ?? '<Categories>',
                style: textTheme.titleLarge,
              ),
            ),
            if (categories.entries.isNotEmpty)
              ReorderableListView(
                primary: false,
                shrinkWrap: true,
                onReorderItem: (int oldIndex, int newIndex) =>
                    _saveCategoryChange(context, () => categories.reorder(oldIndex, newIndex)),
                children: [
                  for ((int, WorkCategory) category in categories.entries.indexed)
                    ListTile(
                      key: Key("${category.$1} ${category.$2.id}"),
                      title: Text(category.$2.displayName),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: Icon(Icons.edit_outlined),
                            onPressed: () =>
                                _showNewCategoryDialog(context, existingCategory: category.$2),
                          ),
                          IconButton(
                            icon: Icon(Icons.delete_outline_outlined),
                            onPressed: () => showDeleteConfirmationDialog(
                              context: context,
                              detailText: (l) =>
                                  l?.deleteCategoryConfirmationDialog(category.$2.displayName),
                              onDelete: () => unawaited(
                                _saveCategoryChange(context, () => categories.remove(category.$2)),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              )
            else
              Text(
                loc?.noExistingCategories ?? '<noCategories>',
                style: textTheme.bodySmall,
                textAlign: TextAlign.center,
              ),
            if (categories.entries.isNotEmpty) SizedBox(height: 8),
            ElevatedButton(
              onPressed: () => _showNewCategoryDialog(context),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      loc?.addNewCategory ?? '<addNewCategory>',
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Icon(Icons.add),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  void _showNewCategoryDialog(BuildContext pageContext, {WorkCategory? existingCategory}) {
    AppLocalizations? loc = AppLocalizations.of(pageContext);
    TextEditingController controller = TextEditingController(text: existingCategory?.displayName);
    GlobalKey<FormState> formKey = GlobalKey<FormState>();
    showDialog(
      context: pageContext,
      builder: (context) {
        return AlertDialog(
          scrollable: true,
          title: Text((existingCategory == null ? loc?.addNewCategory : loc?.editCategory) ?? ''),
          content: Form(
            key: formKey,
            child: TextFormField(
              autofocus: true,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return loc?.emptyCategoryNameError ?? '<emptyCategory>';
                }
                return null;
              },
              controller: controller,
              decoration: InputDecoration(hintText: loc?.category),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(loc?.cancel ?? '<cancel>'),
            ),
            ElevatedButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  WorkCategories categories = Provider.of<WorkCategories>(context, listen: false);
                  final AsyncCallback save;
                  if (existingCategory != null) {
                    String oldName = existingCategory.displayName;
                    save = () => categories.updateEntry(
                      existingCategory,
                      existingCategory..displayName = controller.text,
                    );
                    WorkEntries workEntries = Provider.of<WorkEntries>(context, listen: false);

                    Iterable<WorkEntry> entriesWithThisCategory = workEntries.entries.where(
                      (entry) => entry.categories.any(
                        (category) =>
                            category.displayName == oldName && category.id == existingCategory.id,
                      ),
                    );
                    for (WorkEntry entry in entriesWithThisCategory) {
                      WorkEntry newEntry = entry.copyWith(
                        categories: [
                          for (EmbeddedWorkCategory category in entry.categories)
                            if (category.id == existingCategory.id &&
                                category.displayName == oldName)
                              category..displayName = controller.text
                            else
                              category,
                        ],
                        lastEdit: Value<DateTime?>(clock.now().toUtc()),
                      );
                      workEntries.updateEntry(entry, newEntry..id = entry.id);
                    }
                  } else {
                    save = () => categories.add(
                      WorkCategory(controller.text, listIndex: categories.entries.length),
                    );
                  }
                  Navigator.of(context).pop();
                  // The warning must outlive the editor dialog that was just closed.
                  // ignore: many_lints/use_closest_build_context
                  unawaited(_saveCategoryChange(pageContext, save));
                }
              },
              child: Text((existingCategory == null ? loc?.add : loc?.save) ?? '<add/save>'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _saveCategoryChange(BuildContext context, AsyncCallback save) async {
    try {
      await save();
    } catch (error, stackTrace) {
      log('Failed to save categories', error: error, stackTrace: stackTrace);
      if (!context.mounted) return;
      final AppLocalizations loc = AppLocalizations.of(context)!;
      await showDialog<void>(
        context: context,
        builder: (BuildContext dialogContext) => AlertDialog(
          scrollable: true,
          title: Text(loc.categorySaveFailedTitle),
          content: Text(loc.categorySaveFailedMessage),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(MaterialLocalizations.of(dialogContext).okButtonLabel),
            ),
          ],
        ),
      );
    }
  }
}
