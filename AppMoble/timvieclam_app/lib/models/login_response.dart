// lib/models/login_response.dart
import 'package:flutter/foundation.dart';

class LoginResponse {
  final String message;
  final int tkId;
  final String tkName;
  final String role;
  final int? ctID;
  final String? ntdName;
  final String token;

  LoginResponse({
    required this.message,
    required this.tkId,
    required this.tkName,
    required this.role,
    this.ctID,
    this.ntdName,
    required this.token,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    // IN RA ĐỂ CHẮN CHẮN XEM SERVER TRẢ VỀ GÌ
    debugPrint("=== SERVER TRẢ VỀ SAU KHI LOGIN ===");
    debugPrint(json.toString());
    debugPrint("=====================================");

    return LoginResponse(
      message: json['message'] as String? ?? '',
      tkId: json['tkId'] as int? ?? 0,
      tkName: json['tkName'] as String? ?? '',
      role: json['role'] as String? ?? '',
      ctID: json['ctID'] as int?,
      ntdName: json['ntdName'] as String?,
      // CHUẨN 100% THEO JSON CỦA BẠN – DÙNG CHỮ THƯỜNG
      token: json['token'] as String? ?? '',
    );
  }
}