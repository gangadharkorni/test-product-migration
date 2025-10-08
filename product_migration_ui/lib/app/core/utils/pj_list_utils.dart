import 'package:collection/collection.dart';

extension ListExtensions<T> on List<T> {
  List<T> removeFirstOccurrence(T element) {
    final newList = List<T>.from(this);
    final index = newList.indexOf(element);
    if (index != -1) {
      newList.removeAt(index);
    }
    return newList;
  }

  bool unorderedEqualTo(List<T> list) {
    if (length != list.length) {
      return false;
    }
    return const DeepCollectionEquality.unordered().equals(this, list);
  }
}
