/// Pure validation rules, used by forms and by the business layer.
abstract final class Validators {
  static final RegExp _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
  static final RegExp _name = RegExp(r"^[\p{L}][\p{L} '-]+$", unicode: true);
  static final RegExp _letter = RegExp(r'[A-Za-z]');
  static final RegExp _digit = RegExp(r'\d');

  static String? name(String? value) {
    final String text = value?.trim() ?? '';
    if (text.length < 2) {
      return 'Name must have at least 2 letters';
    }
    return _name.hasMatch(text)
        ? null
        : 'Name cannot contain digits or symbols';
  }

  static String? email(String? value) {
    return _email.hasMatch(value?.trim() ?? '')
        ? null
        : 'Enter a valid email, e.g. name@mail.com';
  }

  static String? password(String? value) {
    final String text = value ?? '';
    if (text.length < 6) {
      return 'Password must have at least 6 characters';
    }
    if (!text.contains(_letter) || !text.contains(_digit)) {
      return 'Password must contain letters and digits';
    }
    return null;
  }

  static String? notEmpty(String? value, String message) {
    return (value == null || value.isEmpty) ? message : null;
  }

  /// Validator that checks that a field equals another one.
  static String? Function(String?) matches(String Function() original) {
    return (String? value) =>
        value == original() ? null : 'Passwords do not match';
  }
}
