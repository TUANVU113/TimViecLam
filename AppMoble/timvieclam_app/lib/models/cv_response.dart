// lib/models/cv_response.dart
class CVResponse {
  final String message;
  final int hsId;
  final String hsName;
  final String viTriFile;

  CVResponse({
    required this.message,
    required this.hsId,
    required this.hsName,
    required this.viTriFile,
  });

  factory CVResponse.fromJson(Map<String, dynamic> json) {
    return CVResponse(
      message: json['message'] ?? '',
      hsId: json['hsId'] ?? 0,
      hsName: json['hsName'] ?? 'Chưa đặt tên',
      viTriFile: json['viTriFile'] ?? '',
    );
  }
}
  // === MODEL CHO MỘT HỒ SƠ ===
class HoSoItem {
  final int hsid;
  final String hsName;
  final String? viTriFile;

  HoSoItem({required this.hsid, required this.hsName, this.viTriFile});

  factory HoSoItem.fromJson(Map<String, dynamic> json) {
    return HoSoItem(
      hsid: json['hsid'] ?? json['hsId'] ?? 0,
      hsName: json['hsName'] ?? 'Chưa đặt tên',
      viTriFile: json['viTriFile'] as String?,
    );
  }
}
