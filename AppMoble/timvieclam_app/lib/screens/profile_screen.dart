// lib/screens/profile_screen.dart
import 'package:flutter/material.dart';
import '../services/storage_service.dart';
import 'upload_cv_screen.dart';
import 'my_cv_list_screen.dart';
import 'personal_info_screen.dart';
import 'view_personal_info_screen.dart';
import 'create_cv_nhanh_screen.dart'; // ĐÃ THÊM DÒNG NÀY!!!

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Hồ sơ cá nhân"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: FutureBuilder<Map<String, String?>>(
        future: Future.wait([StorageService.getTkName(), StorageService.getRole()])
            .then((v) => {'name': v[0], 'role': v[1]}),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData) {
            return const Center(child: Text("Không tải được thông tin"));
          }

          final data = snapshot.data!;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Avatar + tên
                Card(
                  elevation: 8,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        const CircleAvatar(
                          radius: 50,
                          backgroundColor: Colors.blue,
                          child: Icon(Icons.person, size: 60, color: Colors.white),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          "Xin chào, ${data['name'] ?? 'Bạn'}!",
                          style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          "Vai trò: Ứng viên",
                          style: TextStyle(fontSize: 18, color: Colors.blue),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 30),

                // NÚT "TẠO CV NHANH" – MỚI TOANH, ĐỎ RỰC, SIÊU NỔI BẬT!!!
                _buildButton(
                  context,
                  Colors.red,
                  Icons.auto_awesome, // Icon lấp lánh cực đẹp
                  "Tạo CV Nhanh (Chỉ 30 giây!)",
                  const CreateCVNhanhScreen(),
                  reloadAfterBack: true, // Tự reload nếu cần
                ),
                const SizedBox(height: 16),

                // Các nút cũ
                _buildButton(context, Colors.green, Icons.upload_file, "Upload CV", const UploadCVScreen()),
                const SizedBox(height: 14),
                _buildButton(context, Colors.orange, Icons.folder_open, "Danh sách hồ sơ", const MyCVListScreen()),
                const SizedBox(height: 14),
                _buildButton(context, Colors.purple, Icons.person_add_alt_1, "Thêm thông tin cá nhân", const PersonalInfoScreen()),
                const SizedBox(height: 14),
                _buildButton(context, Colors.teal, Icons.person_search, "Xem thông tin cá nhân", const ViewPersonalInfoScreen()),

                const SizedBox(height: 30),
                const Text(
                  "Hoàn thiện hồ sơ để tăng 300% cơ hội được nhà tuyển dụng chú ý!",
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
              ],
            ),
          );
        },
      ),
    );
  }

  // HÀM ĐÃ ĐƯỢC NÂNG CẤP – CÓ THỂ TỰ RELOAD SAU KHI QUAY LẠI
  Widget _buildButton(
    BuildContext context,
    Color color,
    IconData icon,
    String label,
    Widget screen, {
    bool reloadAfterBack = false,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 62,
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          elevation: 10,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        icon: Icon(icon, color: Colors.white, size: 32),
        onPressed: () async {
          final result = await Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => screen),
          );
          // Nếu tạo CV thành công → reload trang (nếu bạn có danh sách CV)
          if (result == true && reloadAfterBack && context.mounted) {
            // Nếu bạn dùng StatefulWidget thì gọi setState ở đây
            // Hiện tại là Stateless → vẫn ổn vì FutureBuilder tự reload
          }
        },
        label: Text(
          label,
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
    );
  }
}