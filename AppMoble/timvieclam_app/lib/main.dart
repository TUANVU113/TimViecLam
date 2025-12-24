// lib/main.dart
import 'package:flutter/material.dart';
import 'screens/auth_screen.dart';
import 'screens/main_screen.dart';
import 'services/storage_service.dart';
import 'services/api_service.dart'; // THÊM DÒNG NÀY

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await StorageService.getToken(); // Đảm bảo storage khởi động
  await ApiService.initDio(); // KHỞI TẠO DIO SẠCH TỪ ĐẦU

  // KIỂM TRA TOKEN
  final token = await StorageService.getToken();
  final isLoggedIn = token != null && token.isNotEmpty;

  // SIÊU QUAN TRỌNG: NẾU KHÔNG CÓ TOKEN → RESET DIO ĐỂ TRÁNH DÍNH TOKEN CŨ!!!
  if (!isLoggedIn) {
    // FORCE XÓA LẠI 1 LẦN NỮA KHI APP KHỞI ĐỘNG!!!
    await StorageService.logout();
    ApiService.resetAuth();
    debugPrint("FORCE CLEAR TOKEN KHI APP KHỞI ĐỘNG – KHÔNG CÒN CƠ HỘI DÍNH USER CŨ!!!");
  }

  runApp(MyApp(isLoggedIn: isLoggedIn));
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;
  const MyApp({required this.isLoggedIn, super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TimViecLam',
      theme: ThemeData(useMaterial3: true, primarySwatch: Colors.blue),
      home: isLoggedIn ? const MainScreen() : const AuthScreen(),
    );
  }
}