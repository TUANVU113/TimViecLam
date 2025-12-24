// lib/screens/my_cv_list_screen.dart
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../services/api_service.dart';
import '../models/cv_response.dart';
import 'cv_detail_screen.dart';


class MyCVListScreen extends StatefulWidget {
  const MyCVListScreen({super.key});

  @override
  State<MyCVListScreen> createState() => _MyCVListScreenState();
}

class _MyCVListScreenState extends State<MyCVListScreen> {
  late Future<List<HoSoItem>> _hoSoFuture;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    setState(() {
      _hoSoFuture = ApiService.getListHoSo();
    });
  }

  Future<void> _deleteHoSo(int hsId, String hsName) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text("Xác nhận xóa hồ sơ", style: TextStyle(color: Colors.red)),
        content: Text("Bạn có chắc muốn xóa hồ sơ:\n\n\"$hsName\"?\n\nHành động này không thể hoàn tác!"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text("Hủy")),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text("Xóa vĩnh viễn", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    try {
      await ApiService.deleteHoSo(hsId);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Đã xóa hồ sơ thành công!"), backgroundColor: Colors.green),
      );
      _loadData(); // Tự động làm mới danh sách
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString()), backgroundColor: Colors.red),
      );
    }
  }

  Future<void> _openCV(String? filePath) async {
    if (filePath == null || filePath.trim().isEmpty) return;
    final fileName = filePath.split('\\').last.split('/').last;
    final url = "${ApiService.baseUrl}/Upload/$fileName";
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Danh sách hồ sơ của tôi"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: FutureBuilder<List<HoSoItem>>(
        future: _hoSoFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) return Center(child: Text("Lỗi: ${snapshot.error}"));
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Bạn chưa có hồ sơ nào", style: TextStyle(fontSize: 18)));
          }

          final list = snapshot.data!;
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: list.length,
            itemBuilder: (context, index) {
              final item = list[index];
              final hasFile = item.viTriFile?.isNotEmpty ?? false;
              final isQuickCV = !hasFile; // CV tạo nhanh = không có file upload

              return Card(
                elevation: 8,
                margin: const EdgeInsets.symmetric(vertical: 8),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: ListTile(
                  leading: CircleAvatar(
                    radius: 30,
                    backgroundColor: hasFile ? Colors.green : Colors.orange.shade700,
                    child: Icon(
                      hasFile ? Icons.description : Icons.auto_awesome,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                  title: Text(
                    item.hsName,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  subtitle: Text(
                    hasFile ? "CV Upload – Nhấn để xem file" : "CV Tạo Nhanh – Nhấn để xem chi tiết",
                    style: TextStyle(color: hasFile ? Colors.green : Colors.orange.shade700),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (isQuickCV)
                        IconButton(
                          icon: const Icon(Icons.visibility, color: Colors.blue, size: 28),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => CVDetailScreen(
                                  hoSoId: item.hsid,
                                  hoSoName: item.hsName,
                                ),
                              ),
                            );
                          },
                          tooltip: "Xem chi tiết CV",
                        ),
                      IconButton(
                        icon: const Icon(Icons.delete_forever, color: Colors.red, size: 28),
                        onPressed: () => _deleteHoSo(item.hsid, item.hsName),
                        tooltip: "Xóa hồ sơ",
                      ),
                    ],
                  ),
                  onTap: hasFile
                      ? () => _openCV(item.viTriFile)
                      : () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => CVDetailScreen(
                                hoSoId: item.hsid,
                                hoSoName: item.hsName,
                              ),
                            ),
                          );
                        },
                ),
              );
            },
          );
        },
      ),
    );
  }
}