// lib/services/storage_service.dart
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../models/login_response.dart';
import 'package:flutter/foundation.dart';
import 'api_service.dart';

class StorageService {
  // SỬA TẠI ĐÂY: KHÔNG DÙNG CONST NỮA
  static final _storage = FlutterSecureStorage(aOptions: _getAndroidOptions());

  // Hàm này phải là static và trả về AndroidOptions
  static AndroidOptions _getAndroidOptions() => const AndroidOptions(
        encryptedSharedPreferences: true,
      );

  static Future<void> saveUser(LoginResponse data) async {
    debugPrint("ĐANG LƯU THÔNG TIN NGƯỜI DÙNG:");
    ApiService.resetAuth(); // ← DÒNG THẦN THÁNH NÀY!!!
    debugPrint("Token: ${data.token}");
    debugPrint("Tên: ${data.tkName}");
    debugPrint("Role: ${data.role}");

    if (data.token.isEmpty) {
      debugPrint("CẢNH BÁO: TOKEN BỊ RỖNG – SẼ KHÔNG THỂ UPLOAD CV!");
    } else {
      debugPrint("TOKEN ĐÃ LƯU THÀNH CÔNG – DÀI ${data.token.length} KÝ TỰ");
    }

    await _storage.write(key: 'token', value: data.token);
    await _storage.write(key: 'tkId', value: data.tkId.toString());
    await _storage.write(key: 'tkName', value: data.tkName);
    await _storage.write(key: 'role', value: data.role);
  }

  static Future<String?> getToken() async {
    final token = await _storage.read(key: 'token');
   debugPrint("LẤY TOKEN RA: ${token == null ? 'NULL' : 'CÓ – DÀI ${token.length} KÝ TỰ'}");
    return token;
  }

  static Future<String?> getTkName() => _storage.read(key: 'tkName');
  static Future<String?> getRole() => _storage.read(key: 'role');

  static Future<bool> isLoggedIn() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }

  static Future<void> logout() async {
    ApiService.resetAuth();
    
    // SIÊU SIÊU SIÊU QUAN TRỌNG: XÓA TOKEN RIÊNG + FORCE CLEAR CACHE!!!
    await _storage.delete(key: 'token');
    await _storage.delete(key: 'tkId');
    await _storage.delete(key: 'tkName');
    await _storage.delete(key: 'role');
    
    // DÒNG THẦN THÁNH CHẾT NGƯỜI – BẮT BUỘC PHẢI CÓ TRÊN ANDROID EMULATOR!!!
    await _storage.deleteAll(); // Vẫn giữ để chắc chắn
    debugPrint("ĐÃ XÓA SẠCH HOÀN TOÀN TOKEN – KHÔNG CÒN CACHE NỮA!!!");
  }

  
}