// lib/models/suggested_job_model.dart
class SuggestedJob {
  final int tinId;
  final String tieuDe;
  final String congTy;
  final String? chucDanh;
  final String? diaDiem;
  final String ngayDang;
  final String hanNop;
  final double phuHop;

  SuggestedJob({
    required this.tinId,
    required this.tieuDe,
    required this.congTy,
    this.chucDanh,
    this.diaDiem,
    required this.ngayDang,
    required this.hanNop,
    required this.phuHop,
  });

  factory SuggestedJob.fromJson(Map<String, dynamic> json) {
    return SuggestedJob(
      tinId: json['tinId'] ?? 0,
      tieuDe: json['tieuDe']?.toString() ?? "Không có tiêu đề",
      congTy: json['congTy']?.toString() ?? "Chưa cung cấp",
      chucDanh: json['chucDanh']?.toString(),
      diaDiem: json['diaDiem']?.toString(),
      ngayDang: json['ngayDang']?.toString() ?? "",
      hanNop: json['hanNop']?.toString() ?? "",
      phuHop: (json['phuHop'] is num) ? (json['phuHop'] as num).toDouble() : 0.0,
    );
  }
}