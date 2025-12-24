// lib/models/job_detail_model.dart
class JobDetailModel {
  final int ttdid;
  final String tieuDe;
  final String mieuTa;
  final String yeuCau;
  final int tuoi;
  final DateTime ngayDang;
  final DateTime hanNop;
  final String ntdName;
  final String? logo;

  // ID (có thể null nếu từ kết quả tìm kiếm)
  final int? loaihinhID;
  final int? chucdanhID;
  final int? kinhnghiemID;
  final int? bangcapID;
  final int? linhvucIID;
  final int? vitriID;

  // TÊN HIỂN THỊ – BẮT BUỘC PHẢI CÓ TRONG MODEL!!!
  String loaiHinhName;
  String chucDanhName;
  String kinhNghiemName;
  String bangCapName;
  String linhVucName;
  String viTriName;

  JobDetailModel({
    required this.ttdid,
    required this.tieuDe,
    required this.mieuTa,
    required this.yeuCau,
    required this.tuoi,
    required this.ngayDang,
    required this.hanNop,
    required this.ntdName,
    this.logo,
    this.loaihinhID,
    this.chucdanhID,
    this.kinhnghiemID,
    this.bangcapID,
    this.linhvucIID,
    this.vitriID,
    this.loaiHinhName = "Đang tải...",
    this.chucDanhName = "Đang tải...",
    this.kinhNghiemName = "Đang tải...",
    this.bangCapName = "Đang tải...",
    this.linhVucName = "Đang tải...",
    this.viTriName = "Đang tải...",
  });

  factory JobDetailModel.fromJson(Map<String, dynamic> json) {
    var data = json['data'] ?? json['Data'] ?? json;

    String? logoUrl = data['logo'] as String?;
    if (logoUrl != null && logoUrl.trim().isNotEmpty && !logoUrl.startsWith('http')) {
      // Lấy tên file cuối cùng (tránh lỗi nếu có đường dẫn)
    String fileName = logoUrl.trim();
    if (fileName.contains('/')) {
      fileName = fileName.split('/').last;
    }
    if (fileName.contains('\\')) {
      fileName = fileName.split('\\').last;
    }
    logoUrl = "http://10.0.3.2:5071/api/CongTy/logo/$fileName";
    }

    return JobDetailModel(
      ttdid: data['ttdid'] ?? data['id'] ?? 0,
      tieuDe: (data['tieuDe'] ?? data['TieuDe'] ?? "Không có tiêu đề").toString(),
      mieuTa: (data['mieuTa'] ?? data['MieuTa'] ?? "").toString(),
      yeuCau: (data['yeuCau'] ?? data['YeuCau'] ?? "").toString(),
      tuoi: data['tuoi'] is int ? data['tuoi'] : (int.tryParse(data['tuoi'].toString()) ?? 0),
      ngayDang: DateTime.tryParse(data['ngayDang']?.toString() ?? "") ?? DateTime.now(),
      hanNop: DateTime.tryParse(data['hanNop']?.toString() ?? "") ?? DateTime.now(),
      ntdName: (data['ntdName'] ?? data['tenCongTy'] ?? "Công ty").toString(),
      logo: logoUrl,

      // LẤY ID NẾU CÓ
      loaihinhID: _toInt(data['loaihinhID'] ?? data['LoaiHinhID']),
      chucdanhID: _toInt(data['chucdanhID'] ?? data['ChucDanhID']),
      kinhnghiemID: _toInt(data['kinhnghiemID'] ?? data['KinhNghiemID']),
      bangcapID: _toInt(data['bangcapID'] ?? data['BangCapID']),
      linhvucIID: _toInt(data['linhvucIID'] ?? data['LinhVucID']),
      vitriID: _toInt(data['vitriID'] ?? data['ViTriID']),

      // TÊN MẶC ĐỊNH
      loaiHinhName: "Đang tải...",
      chucDanhName: "Đang tải...",
      kinhNghiemName: "Đang tải...",
      bangCapName: "Đang tải...",
      linhVucName: "Đang tải...",
      viTriName: "Đang tải...",
    );
  }

  static int? _toInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is String) return int.tryParse(value);
    return null;
  }
}