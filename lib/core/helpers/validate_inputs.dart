
import 'package:osolutions_riverpod/core/helpers/extension.dart';

class ValidateInputs {
  static String? validateText(String ?value, String error) {
    if (value.isNullOrEmpty) {
      return error;
    }
    return null;
  }
}
