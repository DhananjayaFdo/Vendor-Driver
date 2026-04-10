import 'package:intl/intl.dart';

extension DateExtentions on DateTime {
  String toFilterDate() {
    return DateFormat("yyyy-MM-dd").format(this);
  }

  String toDDMMYYYY() {
    return DateFormat("dd-MM-yyyy").format(this);
  }

  String toHHMM() {
    return DateFormat("HH:mm").format(this);
  }
}
