// lib/screens/cv_detail_screen.dart
import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'edit_cv_nhanh_screen.dart'; // ← THÊM DÒNG NÀY (tạo file này sau)

class CVDetailScreen extends StatefulWidget {
  final int hoSoId;
  final String hoSoName;
  const CVDetailScreen({super.key, required this.hoSoId, required this.hoSoName});

  @override
  State<CVDetailScreen> createState() => _CVDetailScreenState();
}

class _CVDetailScreenState extends State<CVDetailScreen> {
  late Future<Map<String, dynamic>> _detailFuture;
  late Future<void> _loadDropdownsFuture;

  // Cache danh sách để tìm tên theo ID
  Map<int, String> kinhNghiemMap = {};
  Map<int, String> chucDanhMap = {};
  Map<int, String> linhVucMap = {};
  Map<int, String> loaiHinhMap = {};
  Map<int, String> viTriMap = {};

  @override
  void initState() {
    super.initState();
    _detailFuture = ApiService.getHoSoDetail(widget.hoSoId);
    _loadDropdownsFuture = _loadAllDropdowns();
  }

  Future<void> _loadAllDropdowns() async {
    try {
      final results = await Future.wait([
        ApiService.getKinhNghiemList(),
        ApiService.getChucDanhList(),
        ApiService.getLinhVucList(),
        ApiService.getLoaiHinhLamViecList(),
        ApiService.getViTriLamViecList(),
      ]);

      kinhNghiemMap = { for (var e in results[0]) _getId(e, 'knid'): e['knName'] ?? "" };
      chucDanhMap   = { for (var e in results[1]) _getId(e, 'cdid'): e['cdName'] ?? "" };
      linhVucMap    = { for (var e in results[2]) _getId(e, 'lvid'): e['lvName'] ?? "" };
      loaiHinhMap   = { for (var e in results[3]) _getId(e, 'lhid'): e['lhName'] ?? "" };
      viTriMap      = { for (var e in results[4]) _getId(e, 'vtid'): e['vtName'] ?? "" };
    } catch (e) {
      debugPrint("Lỗi tải dropdown: $e");
    }
  }

  int _getId(dynamic item, String key) {
    final val = item[key] ?? item['id'];
    return val is int ? val : int.tryParse(val.toString()) ?? 0;
  }

  String _getName(Map<int, String> map, dynamic id) {
    if (id == null) return "Chưa chọn";
    final intId = id is int ? id : int.tryParse(id.toString());
    return map[intId] ?? "Không xác định";
  }

  // HÀM RELOAD KHI SỬA XONG
  void _reloadData() {
    setState(() {
      _detailFuture = ApiService.getHoSoDetail(widget.hoSoId);
      _loadDropdownsFuture = _loadAllDropdowns();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.hoSoName, style: const TextStyle(fontSize: 18)),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
         // NÚT CHỈNH SỬA ĐẸP LUNG LINH
          IconButton(
            icon: const Icon(Icons.edit, size: 28),
            tooltip: "Chỉnh sửa CV",
            onPressed: () async {
              // ĐỢI DATA HOÀN TẤT TRƯỚC KHI MỞ MÀN HÌNH SỬA
              final currentData = await _detailFuture;
              if (!mounted) return;

              final needReload = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => EditCVNhanhScreen(
                    hoSoId: widget.hoSoId,
                    initialData: currentData, // TRUYỀN DATA ĐÃ CÓ SẴN – KHÔNG LỖI NỮA!!!
                  ),
                ),
              );
              if (needReload == true) {
                _reloadData();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("CV đã được cập nhật!"), backgroundColor: Colors.green),
                );
              }
            },
          ),
        ],
      ),
      body: FutureBuilder<Map<String, dynamic>>(
        future: _detailFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError || !snapshot.hasData) {
            return Center(child: Text("Lỗi: ${snapshot.error}"));
          }

          final data = snapshot.data!;
          String? avatarUrl;
          final rawAvatar = data['avata'] ?? data['Avata'];
          if (rawAvatar != null && rawAvatar.toString().trim().isNotEmpty) {
            final fileName = rawAvatar.toString().trim().split('/').last;
            avatarUrl = "${ApiService.baseUrl}api/Upload/$fileName";
          }

          return FutureBuilder<void>(
            future: _loadDropdownsFuture,
            builder: (context, dropdownSnapshot) {
              if (dropdownSnapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              return SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: CircleAvatar(
                        radius: 70,
                        backgroundImage: avatarUrl != null ? NetworkImage(avatarUrl) : null,
                        child: avatarUrl == null ? const Icon(Icons.person, size: 80) : null,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Center(
                      child: Text(
                        data['tenUngVien'] ?? "Chưa có tên",
                        style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Center(child: Text("CV: ${widget.hoSoName}", style: const TextStyle(fontSize: 18, color: Colors.grey))),

                    const Divider(height: 40, thickness: 2),

                    _buildInfoRow(Icons.phone, "Điện thoại", data['phoneHoSo']),
                    _buildInfoRow(Icons.email, "Email", data['mailHoSo']),
                    _buildInfoRow(Icons.monetization_on, "Mức lương mong muốn", data['mucLuong'] != null ? "${data['mucLuong']} triệu" : "Thương lượng"),
                    _buildInfoRow(Icons.school, "Học vấn", data['hocVan']),

                    _buildInfoRow(Icons.work_history, "Kinh nghiệm", _getName(kinhNghiemMap, data['namKinhNghiemID'])),
                    _buildInfoRow(Icons.card_travel, "Chức danh", _getName(chucDanhMap, data['chucDanhID'])),
                    _buildInfoRow(Icons.location_city, "Lĩnh vực", _getName(linhVucMap, data['linhVucID'])),
                    _buildInfoRow(Icons.access_time, "Loại hình làm việc", _getName(loaiHinhMap, data['loaiHinhLamViecID'])),
                    _buildInfoRow(Icons.flag, "Vị trí mong muốn", _getName(viTriMap, data['viTriLamViecID'])),

                    const SizedBox(height: 20),
                    _buildSection("Mục tiêu nghề nghiệp", data['mucTieu']),
                    _buildSection("Chứng chỉ", data['chucChi']),
                    _buildSection("Kỹ năng", data['kyNang']),

                    const SizedBox(height: 40),
                    Center(
                      child: Text(
                        "CV được tạo tự động – Chuyên nghiệp như TopCV!",
                        style: TextStyle(fontSize: 16, fontStyle: FontStyle.italic, color: Colors.blue.shade700),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String? value) {
    if (value == null || value.isEmpty || value == "null") value = "Chưa cập nhật";
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Icon(icon, color: Colors.blue, size: 28),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.grey)),
                const SizedBox(height: 4),
                Text(value, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w500)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(String title, String? content) {
    if (content == null || content.isEmpty || content == "null") content = "Chưa cập nhật";
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.blue)),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Text(content, style: const TextStyle(fontSize: 16, height: 1.6)),
        ),
      ],
    );
  }
}