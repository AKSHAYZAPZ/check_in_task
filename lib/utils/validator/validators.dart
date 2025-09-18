class Validators {
  static String? empty(
      {required String? value,
      String? errorText = "This field cannot be empty"}) {
    if ((value ?? "").trim().isEmpty) {
      return errorText;
    }
    return null;
  }

  static String? phoneOrUsername({required String? value}) {
    final val = (value ?? '').trim();
    if (val.isEmpty) return "Please Enter phone number or username";

    final isPhone = RegExp(r'^\d{10}$');
    final isUsername = RegExp(r'^[a-zA-Z0-9_]{3,}$');

    if (!isPhone.hasMatch(val) && !isUsername.hasMatch(val)) {
      return "Enter a valid phone number or username";
    }
    return null;
  }

  static String? passcode({required String? value}) {
    final val = (value ?? '').trim();
    if (val.isEmpty) return "Please enter passcode";
    if (val.length < 4) return "Passcode must be 4 digits";
    return null;
  }
}
