class ErrorModel {
  final int status;
  final String errorMessage;

  ErrorModel({required this.status, required this.errorMessage});

  factory ErrorModel.fromJson(Map<String, dynamic> jsonData) {
    String message = '';
    if (jsonData['messages'] is String) {
      message = jsonData['messages'];
    } else if (jsonData['messages'] is List) {
      message = (jsonData['messages'] as List).join('\n');
    } else {
      message = 'حدث خطأ غير معروف';
    }

    return ErrorModel(status: jsonData['status'] ?? 500, errorMessage: message);
  }
}
