// lib/screens/home_tab_screen.dart  (tạo file mới – đây là "Home" mới của bạn)
import 'package:flutter/material.dart';
import '../services/storage_service.dart';

class HomeTabScreen extends StatelessWidget {
  const HomeTabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Chào mừng đến với", style: TextStyle(fontSize: 18)),
            const Text("TimViecLam", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.blue)),
            const SizedBox(height: 30),
            FutureBuilder<Map<String, String?>>(
              future: Future.wait([StorageService.getTkName(), StorageService.getRole()])
                  .then((v) => {'name': v[0], 'role': v[1]}),
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  final data = snapshot.data!;
                  return Card(
                    elevation: 8,
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Xin chào, ${data['name'] ?? 'Bạn'}!", 
                               style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 10),
                          Text(" ${data['role'] == 'UngVien' ? 'Ứng viên' : 'Ứng Viên'}",
                               style: const TextStyle(fontSize: 18, color: Colors.blue)),
                          const SizedBox(height: 20),
                          const Text("Bắt đầu tìm việc ngay hôm nay nào!", style: TextStyle(fontSize: 16)),
                        ],
                      ),
                    ),
                  );
                }
                return const Card(child: Padding(padding: EdgeInsets.all(20), child: CircularProgressIndicator()));
              },
            ),
            const Spacer(),
            Center(child: Image.asset('assets/images/job_search.png', height: 200)), // bạn có thể thêm ảnh sau
          ],
        ),
      ),
    );
  }
}