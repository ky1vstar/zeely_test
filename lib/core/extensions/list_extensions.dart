import 'dart:math';

extension ListExtensions<E> on List<E> {
  E randomElement([Random? random]) {
    if (isEmpty) {
      throw StateError('Cannot get a random element from an empty list.');
    }
    final index = (random ?? Random()).nextInt(length);
    return this[index];
  }
}
