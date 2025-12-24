// lib/screens/main_screen.dart
import 'package:flutter/material.dart';
import '../services/storage_service.dart';
import '../services/api_service.dart';
import '../screens/auth_screen.dart';
import 'jobs_screen.dart';
import 'my_jobs_screen.dart';
import 'notifications_screen.dart';
import 'profile_screen.dart';
import '../widgets/filter_bottom_sheet.dart'; // THÊM DÒNG NÀY – SIÊU QUAN TRỌNG!!!
import 'suggested_jobs_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  // Bộ lọc
  String _keyword = "";
  int? _loaiHinhId;
  int? _chucDanhId;
  int? _kinhNghiemId;
  int? _bangCapId;
  int? _linhVucId;
  int? _viTriId;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final email = await ApiService.getCurrentUserEmail();
      debugPrint("USER ĐĂNG NHẬP: $email");
    });
  }

  Future<void> _logout() async {
    await StorageService.logout();
    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const AuthScreen()),
      (route) => false,
    );
  }

  void _openFilter() {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => FilterBottomSheet(
      initialKeyword: _keyword,
      loaiHinhId: _loaiHinhId,
      chucDanhId: _chucDanhId,
      kinhNghiemId: _kinhNghiemId,
      bangCapId: _bangCapId,
      linhVucId: _linhVucId,
      viTriId: _viTriId,
      onApply: (filters) {
        setState(() {
          _keyword = filters['keyword'] ?? "";
          _loaiHinhId = filters['loaiHinh'];
          _chucDanhId = filters['chucDanh'];
          _kinhNghiemId = filters['kinhNghiem'];
          _bangCapId = filters['bangCap'];
          _linhVucId = filters['linhVuc'];
          _viTriId = filters['viTri'];
        });
      },
      onCancel: () {
        setState(() {
          _keyword = "";
          _loaiHinhId = null;
          _chucDanhId = null;
          _kinhNghiemId = null;
          _bangCapId = null;
          _linhVucId = null;
          _viTriId = null;
        });
      },
    ),
  );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tìm kiếm"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
            ElevatedButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SuggestedJobsScreen()),
              );
            },
            icon: const Icon(Icons.auto_awesome, color: Colors.amber),
            label: const Text("Gợi ý"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurple,
              foregroundColor: Colors.white,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.tune, size: 28),
            tooltip: "Bộ lọc",
            onPressed: _openFilter,
          ),
          IconButton(
            icon: const Icon(Icons.logout, size: 26),
            onPressed: () async {
              final confirm = await showDialog<bool>(
                context: context,
                builder: (_) => AlertDialog(
                  title: const Text("Đăng xuất"),
                  content: const Text("Bạn có chắc chắn muốn đăng xuất?"),
                  actions: [
                    TextButton(onPressed: () => Navigator.pop(context, false), child: const Text("Hủy")),
                    TextButton(onPressed: () => Navigator.pop(context, true), child: const Text("Đăng xuất", style: TextStyle(color: Colors.red))),
                  ],
                ),
              );
              if (confirm == true) await _logout();
            },
          ),
        ],
      ),

      body: IndexedStack(
        index: _selectedIndex,
        children: [
          // TRUYỀN BỘ LỌC VÀO JobsScreen CỦA BẠN
          JobsScreen(
            keyword: _keyword,
            loaiHinhId: _loaiHinhId,
            chucDanhId: _chucDanhId,
            kinhNghiemId: _kinhNghiemId,
            bangCapId: _bangCapId,
            linhVucId: _linhVucId,
          ),
          const MyJobsScreen(),
          const NotificationsScreen(),
          const ProfileScreen(),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Trang chủ"),
          BottomNavigationBarItem(icon: Icon(Icons.work), label: "Việc làm"),
          BottomNavigationBarItem(icon: Icon(Icons.notifications), label: "Thông báo"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Hồ sơ"),
        ],
      ),
    );
  }
}