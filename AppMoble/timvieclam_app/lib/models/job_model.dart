// lib/models/job_model.dart
class JobModel {
  final int? id;           // Dùng khi lọc (API search trả "id")
  final int? ttdid;        // Dùng khi không lọc (API list trả "ttdid")
  final String tieuDe;
  final String? mieuTa;
  final String? ctName;
  final String? tenCongTy;
  final String? logo;

  // <<< ĐÂY LÀ 6 FIELD BẮT BUỘC PHẢI CÓ ĐỂ TRUYỀN TÊN KHI LỌC >>>
  final String? loaiHinh;
  final String? chucDanh;
  final String? kinhNghiem;
  final String? bangCap;
  final String? linhVuc;
  final String? viTri;

  JobModel({
    this.id,
    this.ttdid,
    required this.tieuDe,
    this.mieuTa,
    this.ctName,
    this.tenCongTy,
    this.logo,
    this.loaiHinh,
    this.chucDanh,
    this.kinhNghiem,
    this.bangCap,
    this.linhVuc,
    this.viTri,
  });

  factory JobModel.fromJson(Map<String, dynamic> json) {
    String? logoUrl = json['logo'] as String?;
    if (logoUrl != null && logoUrl.trim().isNotEmpty && !logoUrl.startsWith('http')) {
     String fileName = logoUrl.trim();
    if (fileName.contains('/')) {
      fileName = fileName.split('/').last; // lấy phần cuối nếu có đường dẫn
    }
    logoUrl = "http://10.0.3.2:5071/api/CongTy/logo/$fileName";
    }

    return JobModel(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id'].toString() ?? ''),
      ttdid: json['ttdid'] is int ? json['ttdid'] : int.tryParse(json['ttdid'].toString() ?? ''),
      tieuDe: (json['tieuDe'] ?? json['TieuDe'] ?? "Không có tiêu đề").toString(),
      mieuTa: json['mieuTa']?.toString(),
      ctName: json['ctName']?.toString(),
      tenCongTy: json['tenCongTy']?.toString(),
      logo: logoUrl,
      loaiHinh: json['loaiHinh']?.toString(),
      chucDanh: json['chucDanh']?.toString(),
      kinhNghiem: json['kinhNghiem']?.toString(),
      bangCap: json['bangCap']?.toString(),
      linhVuc: json['linhVuc']?.toString(),
      viTri: json['viTri']?.toString(),
    );
  }
}