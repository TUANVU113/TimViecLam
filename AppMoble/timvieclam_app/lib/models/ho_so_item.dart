// lib/models/ho_so_item.dart
class HoSoItem {
  final int hsid;           // ID hồ sơ
  final String? hsName;     // Tên hồ sơ (ví dụ: "CV Flutter 2025", "Hồ sơ chính",...)

  HoSoItem({
    required this.hsid,
    this.hsName,
  });

  factory HoSoItem.fromJson(Map<String, dynamic> json) {
    return HoSoItem(
      hsid: json['hsid'] ?? json['HoSoId'] ?? json['id'] ?? 0,
      hsName: json['hsName'] ??
          json['tenHoSo'] ??
          json['TenHoSo'] ??
          json['tieuDe'] ??
          "CV không tên",
    );
  }

  @override
  String toString() => hsName ?? "CV không tên";
}