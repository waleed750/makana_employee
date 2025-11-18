extension SeparatorExtension<T> on Iterable<T> {
  List<T> joinWith<T>(T separator) {
    if (isEmpty) return [];
    if (length == 1) return List<T>.from(this);
    return List.from(
      map((e) => [e, separator]).expand((element) => element).toList()..removeLast(),
    );
  }
}
