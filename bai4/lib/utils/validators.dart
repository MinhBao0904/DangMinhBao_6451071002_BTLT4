class Validators {
  // Kiểm tra ngày không được trong quá khứ
  static String? validateDate(DateTime? date) {
    if (date == null) return 'Vui lòng chọn ngày';

    final now = DateTime.now();

    // So sánh chỉ ngày (bỏ giờ)
    if (date.isBefore(DateTime(now.year, now.month, now.day))) {
      return 'Ngày không được trong quá khứ';
    }

    return null;
  }
}