import 'package:dio/dio.dart';
import '../models/login_response.dart';
import 'storage_service.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import '../models/cv_response.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'dart:io';
import '../screens/my_jobs_screen.dart';
import '../screens/notifications_screen.dart';
import 'package:timvieclam_app/models/suggested_job_model.dart'; // THÊM DÒNG NÀY


class ApiService {
  // THAY ĐỔI DÒNG NÀY THEO MÁY BẠN NHÉ
  // Trong ApiService class
static String get baseUrl {
  const String url = "http://10.0.3.2:5071";  // URL gốc của bạn
  return url.endsWith('/') ? url : '$url/';   // ← DÒNG QUAN TRỌNG NHẤT!!!
} // Genymotion 5071
  // Nếu dùng Android Studio emulator → đổi thành: http://10.0.2.2:5139

  static final Dio _dio = Dio(BaseOptions(
    baseUrl: baseUrl,
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
    // // THÊM DÒNG NÀY ĐỂ DIO TỰ ĐỘNG FOLLOW REDIRECT
    // validateStatus: (status) => (status ?? 0) < 400,
  ));

  
    // TỰ ĐỘNG GỬI TOKEN CHO MỌI REQUEST – SIÊU ỔN ĐỊNH, KHÔNG ẢNH HƯỞNG CODE CŨ
  static bool _isInitialized = false;

   
  static void resetAuth() {
    _dio.interceptors.clear(); // XÓA SẠCH INTERCEPTOR CŨ
    _isInitialized = false;
    debugPrint("ĐÃ XÓA SẠCH INTERCEPTOR CŨ + RESET DIO – BÂY GIỜ MỚI LÀ SẠCH THẬT SỰ!!!");
  }
  // === HÀM BẮT BUỘC GỌI TRƯỚC MỌI REQUEST ===
  static Future<void> _ensureInitialized() async {
    if (!_isInitialized) {
      await initDio();
    }
  }

  static Future<void> initDio() async {
    _dio.interceptors.clear(); // LUÔN LUÔN XÓA SẠCH TRƯỚC

    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        final token = await StorageService.getToken();
        if (token != null && token.isNotEmpty) {
          options.headers["Authorization"] = "Bearer $token";
          debugPrint("GỬI TOKEN MỚI: ${token.substring(0, 30)}...");
        } else {
          debugPrint("KHÔNG CÓ TOKEN – GỌI API KHÔNG XÁC THỰC");
        }
        handler.next(options);
      },
    ));

    _isInitialized = true;
    debugPrint("DIO ĐÃ ĐƯỢC KHỞI TẠO LẠI HOÀN TOÀN MỚI");
  }

  Future<void> register({
    required String tkName,
    required String sdt,
    required String mail,
    required String password,
    required String uvName,
    required DateTime ngaySinh,
    required String quocGia,
    required String linhvucID,
  }) async {
    await _dio.post('/api/Register/register', data: {
      "tkName": tkName,
      "sdt": sdt,
      "mail": mail,
      "password": password,
      "uvName": uvName,
      "ngaySinh": ngaySinh.toIso8601String(),
      "quocGia": quocGia,
      "linhvucID" : linhvucID,
    });
  }

  Future<LoginResponse> login(String mail, String password) async {
    final response = await _dio.post('/api/Register/login', data: {
      "mail": mail,
      "password": password,
    });
    debugPrint("Response data: ${response.data}");
    return LoginResponse.fromJson(response.data);
  }

   // === UPLOAD CV ===
    static Future<Map<String, dynamic>> uploadCV({
    required String hsName,
    required PlatformFile file,
  }) async {
    await _ensureInitialized(); // THÊM DÒNG NÀY – TỰ ĐỘNG GỬI TOKEN

    final token = await StorageService.getToken();
    if (token == null || token.isEmpty) {
      throw Exception("Không tìm thấy token! Vui lòng đăng nhập lại");
    }

    debugPrint("GỬI TOKEN ĐI UPLOAD CV: ${token.substring(0, 20)}...");

    final formData = FormData.fromMap({
      "hsName": hsName,
      "file": await MultipartFile.fromFile(file.path!, filename: file.name),
    });

    final response = await _dio.post(
      '/api/HoSo/create',
      data: formData,
      // options: Options(headers: {"Authorization": "Bearer $token"}), // BỎ DÒNG NÀY ĐI – ĐÃ TỰ ĐỘNG RỒI
    );

    return response.data;
  }

 // THÊM VÀO CUỐI FILE api_service.dart
static Future<CVResponse> getCVDetail(int hsId) async {
  final token = await StorageService.getToken();
  if (token == null || token.isEmpty) {
    throw Exception("Chưa đăng nhập! Vui lòng đăng nhập lại");
  }

  debugPrint("Đang lấy chi tiết hồ sơ ID: $hsId");

  final response = await _dio.get(
    '/api/HoSo/get/$hsId', // ĐÚNG API CỦA BẠN
    options: Options(headers: {"Authorization": "Bearer $token"}),
  );

  return CVResponse.fromJson(response.data);
}


// === LẤY DANH SÁCH HỒ SƠ CỦA ỨNG VIÊN ===
  static Future<List<HoSoItem>> getListHoSo() async {
    await _ensureInitialized(); // THÊM DÒNG NÀY – TỰ ĐỘNG GỬI TOKEN

    final response = await _dio.get('/api/HoSo/list');
    final data = response.data['data'] as List;
    return data.map((e) => HoSoItem.fromJson(e)).toList();
  }

    // === XÓA HỒ SƠ ===
  static Future<void> deleteHoSo(int hsId) async {
    await _ensureInitialized(); // TỰ ĐỘNG GẮN TOKEN NHỜ INTERCEPTOR

    try {
      final response = await _dio.delete('/api/HoSo/delete/$hsId');

      // Nếu server trả 200 OK → thành công
      if (response.statusCode == 200) {
        debugPrint("Xóa hồ sơ $hsId thành công!");
        return;
      }
    } on DioException catch (e) {
      // Xử lý lỗi chi tiết
      if (e.response?.statusCode == 404) {
        throw Exception("Hồ sơ không tồn tại!");
      }
      if (e.response?.statusCode == 401) {
        throw Exception("Phiên đăng nhập hết hạn! Vui lòng đăng nhập lại");
      }
      if (e.response?.statusCode == 403) {
        throw Exception("Bạn không có quyền xóa hồ sơ này!");
      }

      // Lỗi khác
      final message = e.response?.data?["Message"] ?? e.message;
      throw Exception("Xóa thất bại: $message");
    } catch (e) {
      debugPrint("Lỗi khi xóa hồ sơ: $e");
      rethrow;
    }
  }

    // === THÊM THÔNG TIN CÁ NHÂN ===
  static Future<void> createThongTinCaNhan({
    required String hoVaTen,
    required String gioiTinh,
    required DateTime ngaySinh,
    required String sdt,
    required String email,
    required String quocGia,
    required String tinh,
    required String huyen,
    required String diaChi,
    required String cccd,
    required String noiSinh,
  }) async {
    await _ensureInitialized();// Tự động gửi token

    final data = {
      "HoVaTen": hoVaTen,
      "GioiTinh": gioiTinh,
      "NgaySinh": ngaySinh.toIso8601String(),
      "SDT": sdt,
      "Email": email,
      "QuocGia": quocGia,
      "Tinh": tinh,
      "Huyen": huyen,
      "DiaChi": diaChi,
      "CCCD": cccd,
      "NoiSinh": noiSinh,
    };

    try {
      final response = await _dio.post('/api/thongtincanhan/create', data: data);
      debugPrint("Thêm thông tin cá nhân thành công: ${response.data}");
    } on DioException catch (e) {
      final msg = e.response?.data?["Message"] ?? e.message;
      throw Exception("Thêm thất bại: $msg");
    }
  }

    // === LẤY THÔNG TIN CÁ NHÂN CỦA TÔI ===
  static Future<Map<String, dynamic>?> getMyThongTinCaNhan() async {
   await _ensureInitialized(); // Tự động gửi token

    try {
      final response = await _dio.get('/api/thongtincanhan/me');
      
      if (response.data == null || response.data.toString() == "null") {
        return null;
      }
      return response.data as Map<String, dynamic>;
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw Exception("Phiên đăng nhập hết hạn!");
      }
      throw Exception("Không thể tải thông tin cá nhân: ${e.message}");
    }
  }

static Future<String> getCurrentUserEmail() async {
  final tkName = await StorageService.getTkName();
  return tkName ?? "Chưa có email";
}

  // Thêm vào class ApiService
static Future<void> updateThongTinCaNhan({
    required String hoVaTen,
    required String gioiTinh,
    required DateTime ngaySinh,
    required String sdt,
    required String email,
    required String quocGia,
    required String tinh,
    required String huyen,
    required String diaChi,
    required String cccd,
    required String noiSinh,
  }) async {
    await _ensureInitialized();
    
    final body = {
      "HoVaTen": hoVaTen,
      "GioiTinh": gioiTinh,
      "NgaySinh": ngaySinh.toIso8601String(),
      "SDT": sdt,
      "Email": email,
      "QuocGia": quocGia,
      "Tinh": tinh,
      "Huyen": huyen,
      "DiaChi": diaChi,
      "CCCD": cccd,
      "NoiSinh": noiSinh,
    };

    try {
      await _dio.put('/api/thongtincanhan/update', data: body);
    } on DioException catch (e) {
      throw Exception(e.response?.data?["message"] ?? "Cập nhật thất bại");
    }
  }

static Future<Map<String, dynamic>> taoCVNhanh({
  required String tenHoSo,
  required String tenUngVien,
  required String phone,
  required String email,
  required String hocVan,
  required String mucTieu,
  required String kyNang,
  required String chucChi,
  required String namKinhNghiemID,
  required String mucLuong,
  required String chucDanhID,
  required String loaiHinhLamViecID,
  required String linhVucID,
  required String viTriLamViecID,
  File? avatarFile,
}) async {
  await _ensureInitialized();

  FormData formData = FormData.fromMap({
    "TenHoSo": tenHoSo,
    "TenUngVien": tenUngVien,
    "PhoneHoSo": phone,
    "MailHoSo": email,
    "HocVan": hocVan,
    "MucTieu": mucTieu,
    "KyNang": kyNang,
    "ChucChi": chucChi,
    "NamKinhNghiemID": namKinhNghiemID,
    "MucLuong": mucLuong.isEmpty ? "0" : mucLuong,
    "ChucDanhID": chucDanhID,
    "LoaiHinhLamViecID": loaiHinhLamViecID,
    "LinhVucID": linhVucID,
    "ViTriLamViecID": viTriLamViecID,
    if (avatarFile != null)
      "AvatarFile": await MultipartFile.fromFile(avatarFile.path, filename: avatarFile.path.split('/').last),
  });

  final response = await _dio.post('/api/noidunghoso/tao-cv-nhanh', data: formData);
  return response.data;
}


// THAY TOÀN BỘ 5 HÀM NÀY TRONG ApiService
static Future<List<dynamic>> getChucDanhList() async {
  await _ensureInitialized();
  final res = await _dio.get('/api/chucdanh/list');
  debugPrint("Chức danh: ${res.data}");
  return res.data['data'] ?? []; // ← VIẾT THƯỜNG "data"
}

static Future<List<dynamic>> getKinhNghiemList() async {
  await _ensureInitialized();
  final res = await _dio.get('/api/kinhnghiem/list');
  return res.data['data'] ?? [];
}

static Future<List<dynamic>> getLinhVucList() async {
  await _ensureInitialized();
  final res = await _dio.get('/api/linhvuc/list');
  return res.data['data'] ?? [];
}

static Future<List<dynamic>> getLoaiHinhLamViecList() async {
  await _ensureInitialized();
  final res = await _dio.get('/api/loaihinhlamviec/list');
  return res.data['data'] ?? [];
}

static Future<List<dynamic>> getViTriLamViecList() async {
  await _ensureInitialized();
  final res = await _dio.get('/api/vitri/list');
  return res.data['data'] ?? [];
}
static Future<List<dynamic>> getBangCapList() async {
  await _ensureInitialized();
  final res = await _dio.get('/api/bangcap/list');
  return res.data['data'] ?? [];
}

static Future<List<dynamic>> getDanhSachCV() async {
  await _ensureInitialized(); // Token tự động gửi nhờ interceptor

  final response = await _dio.get('/api/noidunghoso/danh-sach');

  if (response.statusCode == 200) {
    return response.data; // Backend trả về List<HoSoDto>
  } else {
    throw Exception("Lấy danh sách CV thất bại");
  }
}

static Future<Map<String, dynamic>> getHoSoDetail(int hoSoId) async {
  await _ensureInitialized();
  final response = await _dio.get('/api/noidunghoso/$hoSoId');
  return response.data;
}



static Future<void> capNhatHoSo({
  required int hoSoId,
  required String tenHoSo,
  required String tenUngVien,
  required String phoneHoSo,
  required String mailHoSo,
  required String hocVan,
  int? namKinhNghiemId,
  int? mucLuong,
  int? chucDanhId,
  int? loaiHinhLamViecId,
  int? linhVucId,
  int? viTriLamViecId,
  required String mucTieu,
  required String kyNang,
  required String chucChi,
  File? avatarFile,
}) async {
  await _ensureInitialized(); // ← ĐÃ CÓ TOKEN + INTERCEPTOR

  try {
    FormData formData = FormData.fromMap({
      'tenHoSo': tenHoSo,
      'tenUngVien': tenUngVien,
      'phoneHoSo': phoneHoSo,
      'mailHoSo': mailHoSo,
      'hocVan': hocVan,
      'mucTieu': mucTieu,
      'kyNang': kyNang,
      'chucChi': chucChi,
      if (namKinhNghiemId != null) 'namKinhNghiemID': namKinhNghiemId,
      if (mucLuong != null) 'mucLuong': mucLuong,
      if (chucDanhId != null) 'chucDanhID': chucDanhId,
      if (loaiHinhLamViecId != null) 'loaiHinhLamViecID': loaiHinhLamViecId,
      if (linhVucId != null) 'linhVucID': linhVucId,
      if (viTriLamViecId != null) 'viTriLamViecID': viTriLamViecId,
    });

    // Nếu có ảnh thì thêm vào
    if (avatarFile != null) {
      String fileName = avatarFile.path.split('/').last;
      formData.files.add(MapEntry(
        'avatarFile', // ← tên field backend đang mong đợi
        await MultipartFile.fromFile(avatarFile.path, filename: fileName),
      ));
    }

    await _dio.put('/api/noidunghoso/$hoSoId', data: formData);

    debugPrint("CẬP NHẬT CV THÀNH CÔNG!!!");
  } on DioException catch (e) {
    String errorMsg = "Cập nhật thất bại";
    if (e.response?.data != null) {
      errorMsg = e.response?.data["message"] ?? e.response?.data.toString() ?? errorMsg;
    }
    debugPrint("Lỗi cập nhật CV: $errorMsg");
    throw Exception(errorMsg);
  }
}

// === NỘP ĐƠN ỨNG TUYỂN – CHUẨN 100%, KHÔNG LỖI, CHẠY NGON NGAY ===
static Future<void> nopDonUngTuyen({
  required int tinTuyenDungId,
  required int hoSoId,
  String? hoVaTen,
  String? gioiTinh,
  DateTime? ngaySinh,
  String? sdt,
  String? email,
  String? quocGia,
  String? tinh,
  String? huyen,
  String? diaChi,
  String? cccd,
  String? noiSinh,
}) async {
  await _ensureInitialized();

  final Map<String, dynamic> body = {
    "tinTuyenDungId": tinTuyenDungId,
    "hoSoId": hoSoId,
  };

  // Chỉ thêm các field nếu có giá trị thực sự (không gửi rỗng)
  if (hoVaTen != null && hoVaTen.trim().isNotEmpty) body["hoVaTen"] = hoVaTen.trim();
  if (gioiTinh != null && gioiTinh.isNotEmpty) body["gioiTinh"] = gioiTinh;
  if (ngaySinh != null) body["ngaySinh"] = ngaySinh.toIso8601String();
  if (sdt != null && sdt.trim().isNotEmpty) body["sdt"] = sdt.trim();
  if (email != null && email.trim().isNotEmpty) body["email"] = email.trim();
  if (quocGia != null && quocGia.trim().isNotEmpty) body["quocGia"] = quocGia.trim();
  if (tinh != null && tinh.trim().isNotEmpty) body["tinh"] = tinh.trim();
  if (huyen != null && huyen.trim().isNotEmpty) body["huyen"] = huyen.trim();
  if (diaChi != null && diaChi.trim().isNotEmpty) body["diaChi"] = diaChi.trim();
  if (cccd != null && cccd.trim().isNotEmpty) body["cccd"] = cccd.trim();
  if (noiSinh != null && noiSinh.trim().isNotEmpty) body["noiSinh"] = noiSinh.trim();

  try {
    await _dio.post('/api/ungtuyen/nop-don', data: body);
  } on DioException catch (e) {
    String errorMsg = "Ứng tuyển thất bại";
    if (e.response?.data != null) {
      final data = e.response!.data;
      errorMsg = data is Map ? (data["message"] ?? data.toString()) : data.toString();
    }
    throw Exception(errorMsg);
  }
}

static Future<List<UngTuyenResponseDto>> getMyApplications() async {
  await _ensureInitialized();
  final response = await _dio.get('/api/UngTuyen/cua-toi');

  try {
    dynamic result = response.data;

    // Chuẩn hóa về List
    List<dynamic> list = [];
    if (result is List) {
      list = result;
    } else if (result is Map<String, dynamic>) {
      list = result['data'] ?? [];
    } else if (result is String) {
      final decoded = jsonDecode(result);
      list = decoded is List ? decoded : (decoded['data'] ?? []);
    }

    return list.map((e) => UngTuyenResponseDto.fromJson(e as Map<String, dynamic>)).toList();
  } catch (e) {
    debugPrint("Lỗi parse đơn ứng tuyển: $e");
    return []; // Trả rỗng nếu lỗi → không crash
  }
}

// LẤY THÔNG BÁO CỦA ỨNG VIÊN ĐANG ĐĂNG NHẬP
static Future<List<NotificationItem>> getMyNotifications() async {
  await _ensureInitialized(); // tự động thêm token nếu có

  final response = await _dio.get('/api/thongtincanhan/thong-bao-cua-toi');

  final json = response.data;

  // Xử lý nhiều kiểu trả về từ backend
  List<dynamic> list = [];
  if (json['danhSachThongBao'] != null) {
    list = json['danhSachThongBao'];
  } else if (json['DanhSachThongBao'] != null) {
    list = json['DanhSachThongBao'];
  } else if (json is List) {
    list = json;
  }

  return list.map((e) => NotificationItem.fromJson(e as Map<String, dynamic>)).toList();
}

static Future<Map<String, dynamic>> searchJobs({
  required String keyword,
  int? loaiHinhId,
  int? chucDanhId,
  int? kinhNghiemId,
  int? bangCapId,
  int? linhVucId,
  int page = 1,
  int pageSize = 10,
}) async {
  await _ensureInitialized();

  final body = {
    "keyword": keyword,
    if (loaiHinhId != null) "loaiHinhId": loaiHinhId,
    if (chucDanhId != null) "chucDanhId": chucDanhId,
    if (kinhNghiemId != null) "kinhNghiemId": kinhNghiemId,
    if (bangCapId != null) "bangCapId": bangCapId,
    if (linhVucId != null) "linhVucId": linhVucId,
    "page": page,
    "pageSize": pageSize,
    "sortBy": "ngaydang",
    "sortOrder": "desc"
  };

  final response = await _dio.post('/api/find/search', data: body);
  return response.data is String ? jsonDecode(response.data) : response.data;
}

// ... hàm getSuggestedJobs giữ nguyên
static Future<List<SuggestedJob>> getSuggestedJobs() async {
  await _ensureInitialized();

  try {
    final response = await _dio.get('/api/UngTuyen/goi-y-thong-minh');
    final List data = response.data as List;
    return data.map((e) => SuggestedJob.fromJson(e)).toList();
  } catch (e) {
    debugPrint("Lỗi gợi ý: $e");
    return [];
  }
}
 
}