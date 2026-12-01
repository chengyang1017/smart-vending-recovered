import 'package:hooks_riverpod/hooks_riverpod.dart';

class SelectedCategoryNotifier extends Notifier<int?> {
  @override
  int? build() => null;

  void select(int? categoryId) {
    state = categoryId;
  }
}

final selectedCategoryProvider =
    NotifierProvider<SelectedCategoryNotifier, int?>(
  SelectedCategoryNotifier.new,
);