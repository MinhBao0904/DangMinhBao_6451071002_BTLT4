// Model lưu dữ liệu khảo sát
class Survey {
  final List<String> hobbies; // nhiều lựa chọn (checkbox)
  final String satisfaction;  // 1 lựa chọn (radio)
  final String note;          // ghi chú

  Survey({
    required this.hobbies,
    required this.satisfaction,
    required this.note,
  });
}