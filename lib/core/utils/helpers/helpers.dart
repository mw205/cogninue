import 'package:intl/intl.dart';

class Helpers {
  Helpers._();
  static bool textIsArabic({required String text}) {
    return Bidi.isRtlLanguage(text);
  }
}
