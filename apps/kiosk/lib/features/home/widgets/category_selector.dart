import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ducafe_ui_core/ducafe_ui_core.dart';

import '../../products/models/category.dart';
import '../providers/selected_category_provider.dart';

class CategorySelector extends ConsumerWidget {
  const CategorySelector({
    super.key,
    required this.categories,
  });

  final List<Category> categories;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(selectedCategoryProvider);

    final notifier = ref.read(
      selectedCategoryProvider.notifier,
    );

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: <Widget>[
        ChoiceChip(
          label: const Text('All').fontSize(16),
          selected: selected == null,
          onSelected: (_) => notifier.select(null),
        ),
        ...categories.map(
          (category) => ChoiceChip(
            label: Text(category.name).fontSize(16),
            selected: selected == category.id,
            onSelected: (_) => notifier.select(category.id),
          ),
        ),
      ].toRow(
        separator: const SizedBox(width: 12),
      ),
    ).paddingHorizontal(16).paddingVertical(16);
  }
}