// lib/screens/my_jobs_screen.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../services/api_service.dart';

class MyJobsScreen extends StatefulWidget {
  const MyJobsScreen({super.key});

  @override
  State<MyJobsScreen> createState() => _MyJobsScreenState();
}

class _MyJobsScreenState extends State<MyJobsScreen> {
  late Future<List<UngTuyenResponseDto>> _futureApplications;

  @override
  void initState() {
    super.initState();
    _futureApplications = ApiService.getMyApplications();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          "Việc làm của tôi",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        backgroundColor: Colors.orange.shade700,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: FutureBuilder<List<UngTuyenResponseDto>>(
        future: _futureApplications,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.orange),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.wifi_off, size: 80, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text(
                    "Không thể tải dữ liệu",
                    style: TextStyle(fontSize: 18, color: Colors.grey[700]),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton.icon(
                    onPressed: () => setState(() => _futureApplications = ApiService.getMyApplications()),
                    icon: const Icon(Icons.refresh),
                    label: const Text("Thử lại"),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                  ),
                ],
              ),
            );
          }

          final apps = snapshot.data!;
          if (apps.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.work_outline, size: 100, color: Colors.grey[400]),
                  const SizedBox(height: 24),
                  Text(
                    "Chưa có đơn ứng tuyển nào",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Colors.grey[800]),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "Hãy tìm việc và ứng tuyển ngay hôm nay!",
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 24),
                  OutlinedButton.icon(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.search),
                    label: const Text("Tìm việc ngay"),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.orange.shade700,
                      side: BorderSide(color: Colors.orange.shade700),
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                    ),
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              setState(() => _futureApplications = ApiService.getMyApplications());
            },
            color: Colors.orange,
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 100),
              itemCount: apps.length,
              itemBuilder: (context, index) {
                final app = apps[index];
                final statusColor = _getColor(app.trangThai);

                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Đơn ứng tuyển: ${app.tieuDeTin}"),
                          backgroundColor: Colors.orange.shade600,
                        ),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Row(
                        children: [
                          // Avatar trạng thái
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [statusColor, statusColor.withOpacity(0.7)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Icon(
                              _getStatusIcon(app.trangThai),
                              color: Colors.white,
                              size: 32,
                            ),
                          ),
                          const SizedBox(width: 16),

                          // Nội dung chính
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  app.tieuDeTin,
                                  style: const TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  app.tenCongTy,
                                  style: TextStyle(
                                    fontSize: 15,
                                    color: Colors.grey[700],
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Row(
                                  children: [
                                    Icon(Icons.calendar_today, size: 16, color: Colors.grey[600]),
                                    const SizedBox(width: 6),
                                    Text(
                                      "Nộp: ${DateFormat('dd/MM/yyyy').format(app.ngayNop)}",
                                      style: TextStyle(color: Colors.grey[600], fontSize: 14),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          // Trạng thái + mũi tên
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  color: statusColor.withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(color: statusColor.withOpacity(0.3)),
                                ),
                                child: Text(
                                  app.trangThai,
                                  style: TextStyle(
                                    color: statusColor,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 20),
                              Icon(Icons.arrow_forward_ios, size: 18, color: Colors.grey[400]),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }

  Color _getColor(String status) {
    if (status.contains("Đã duyệt") || status.contains("Phê duyệt")) return const Color(0xFF00C853);
    if (status.contains("Chờ") || status.contains("Đang")) return const Color(0xFFFF9800);
    if (status.contains("Từ chối") || status.contains("Không đạt")) return const Color(0xFFF44336);
    return Colors.grey.shade600;
  }

  IconData _getStatusIcon(String status) {
    if (status.contains("Đã duyệt")) return Icons.check_circle;
    if (status.contains("Chờ") || status.contains("Đang")) return Icons.access_time;
    if (status.contains("Từ chối")) return Icons.cancel;
    return Icons.help_outline;
  }
}

// DTO giữ nguyên như cũ
class UngTuyenResponseDto {
  final int ungTuyenId;
  final DateTime ngayNop;
  final String trangThai;
  final String tieuDeTin;
  final String tenCongTy;
  final int tinID;

  UngTuyenResponseDto({
    required this.ungTuyenId,
    required this.ngayNop,
    required this.trangThai,
    required this.tieuDeTin,
    required this.tenCongTy,
    required this.tinID,
  });

  factory UngTuyenResponseDto.fromJson(Map<String, dynamic> json) {
    return UngTuyenResponseDto(
      ungTuyenId: json['ungTuyenId'] ?? 0,
      ngayNop: DateTime.tryParse(json['ngayNop']?.toString() ?? '') ?? DateTime.now(),
      trangThai: json['trangThai'] ?? "Chưa xác định",
      tieuDeTin: json['tieuDeTin'] ?? "Không có tiêu đề",
      tenCongTy: json['tenCongTy'] ?? "Không rõ",
      tinID: json['tinID'] ?? 0,
    );
  }
}