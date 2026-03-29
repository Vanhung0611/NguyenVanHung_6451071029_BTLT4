class Validators {
  static String? validateFullName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Vui lòng nhập họ tên';
    }
    if (value.trim().length < 2) {
      return 'Họ tên phải có ít nhất 2 ký tự';
    }
    return null;
  }

  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Vui lòng nhập email';
    }
    final emailRegex = RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value.trim())) {
      return 'Email không hợp lệ';
    }
    return null;
  }

  /// Returns list of error messages (empty = valid)
  static List<String> validatePasswordRealtime(String value) {
    final errors = <String>[];
    if (value.length < 8) {
      errors.add('Mật khẩu phải có ít nhất 8 ký tự');
    }
    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      errors.add('Hãy thêm ít nhất 1 chữ hoa');
    }
    if (!RegExp(r'[0-9]').hasMatch(value)) {
      errors.add('Hãy thêm ít nhất 1 chữ số');
    }
    if (!RegExp(r'[!@#\$&*~%^()_+\-=\[\]{};:"\\|,.<>\/?]').hasMatch(value)) {
      errors.add('Hãy thêm ký tự đặc biệt');
    }
    return errors;
  }

  static String? validateConfirmPassword(String password, String confirm) {
    if (confirm.isEmpty) return 'Vui lòng xác nhận mật khẩu';
    if (password != confirm) return 'Mật khẩu xác nhận chưa khớp';
    return null;
  }
}