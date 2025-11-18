extension ListUpdateWhereExtension<T> on List<T> {
  void updateWhere(bool Function(T) condition, T updateWith) {
    final index = indexWhere(condition);
    if (index != -1) {
      this[index] = updateWith;
    }
  }
}
