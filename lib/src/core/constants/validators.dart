class Validators {
  static String? emptyValidate(String? value, {String? msg}) {
    if (value == null || value.isEmpty) {
      return msg ?? 'Required';
    } else {
      return null;
    }
  }

  static String? emailValidator(String? value, {String? error}) {
    if (value == null || value.isEmpty) {
      if (error == null) return "Email is empty";
      return error;
    }

    // Regular expression for validating email format
    final emailRegExp = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

    if (!emailRegExp.hasMatch(value)) {
      return 'Please enter a valid email';
    }

    return null;
  }

  static String? validateEmail(String? value) {
    // Regular expression for email validation
    String pattern = r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9]+\.[a-zA-Z]+";
    RegExp regex = RegExp(pattern);

    if (value == null || value.isEmpty) {
      return 'Email is required';
    } else if (!regex.hasMatch(value)) {
      return 'Enter a valid email address';
    } else {
      return null; // The email is valid
    }
  }

  // Method to validate the password based on given criteria
  static String? validatePassword(String? value) {
    // Example validation: check for minimum length, and a mix of characters
    if (value == null || value.isEmpty) {
      return 'Password is required';
    } else if (value.length < 8) {
      return 'Password must be at least 8 characters long';
    } else if (!RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)[a-zA-Z\d!@#\$%^&*(),.?":{}|<>]{8,}$').hasMatch(value)) {
      return 'Enter strong password';
    }
    return null; // Return null if validation is successful
  }

  // Method to confirm if passwords match
  static String? confirmPasswords(String password, String confirmPassword) {
    if (confirmPassword.isEmpty) {
      return 'Confirm password is required';
    } else if (password != confirmPassword) {
      return 'Passwords do not match';
    }
    return null; // Return null if passwords match
  }

  static String? validateWebsite(String? value) {
    String pattern = r'(http|https)://[\w-]+(\.[\w-]+)+([\w.,@?^=%&:/~+#-]*[\w@?^=%&/~+#-])?';
    RegExp regex = RegExp(pattern);

    if ((value ?? "").isNotEmpty && !regex.hasMatch(value ?? "")) {
      return 'Please enter a valid URL';
    } else {
      return null;
    }
  }
}
