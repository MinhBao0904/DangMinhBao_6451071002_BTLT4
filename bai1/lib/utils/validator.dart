// Class chứa các hàm validate
class Validator {
  // kiểm tra rỗng
  static String? validateNotEmpty(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Không được để trống";
    }
    return null;
  }

  // kiểm tra email hợp lệ
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return "Email không được để trống";
    }

    // Regex email đơn giản
    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');

    if (!emailRegex.hasMatch(value)) {
      return "Email không hợp lệ";
    }

    return null;
  }
}