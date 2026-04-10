import 'package:collection/collection.dart';

extension StringExtension on String {
  String capitalize() {
    if (isEmpty) return this;
    return "${this[0].toUpperCase()}${substring(1).toLowerCase()}";
  }

  String capitalize2() {
    List list = split(' ');

    // ignore: unused_element
    String capitalize(String word) {
      if (word.isEmpty) return word;
      return word[0].toUpperCase() + word.substring(1);
    }

    return list.map((capitalize) => null).join(' ');
  }

  String limitText(int limit, {bool isDots = true}) {
    if (length < limit) return this;
    return "${substring(0, limit)}${isDots ? '......' : ''}";
  }

  String getWithInitial() {
    try {
      final data = trim().split(' ');

      if (data.isEmpty) {
        return "";
      } else if (data.length == 1) {
        return data.first;
      } else if (data.length > 1) {
        String name = "";

        data.forEachIndexed((index, element) {
          if (index == 0) {
            name = element;
          } else {
            name = "$name ${element[0]}";
          }
        });

        return "$name.";
      } else {
        return "";
      }
    } catch (e) {
      return "";
    }
  }
}
