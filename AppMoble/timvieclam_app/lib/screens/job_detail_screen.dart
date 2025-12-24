// lib/screens/job_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import '../models/job_detail_model.dart';
import 'apply_job_screen.dart';

class JobDetailScreen extends StatefulWidget {
  final int jobId;

  // NHẬN TÊN TỪ KẾT QUẢ TÌM KIẾM (khi lọc)
  final String? initialLoaiHinh;
  final String? initialChucDanh;
  final String? initialKinhNghiem;
  final String? initialBangCap;
  final String? initialLinhVuc;
  final String? initialViTri;

  const JobDetailScreen({
    super.key,
    required this.jobId,
    this.initialLoaiHinh,
    this.initialChucDanh,
    this.initialKinhNghiem,
    this.initialBangCap,
    this.initialLinhVuc,
    this.initialViTri,
  });

  @override
  State<JobDetailScreen> createState() => _JobDetailScreenState();
}

class _JobDetailScreenState extends State<JobDetailScreen> {
  late Future<JobDetailModel> futureJob;
  final dio = Dio(BaseOptions(baseUrl: "http://10.0.3.2:5071"));

  @override
  void initState() {
    super.initState();
    futureJob = fetchJobAndDetails();
  }

  Future<String> fetchName(String endpoint, int? id) async {
    if (id == null || id <= 0) return "Không yêu cầu";
    try {
      final res = await dio.get('/api/$endpoint/$id').timeout(const Duration(seconds: 8));
      final data = res.data['data'] ?? res.data;
      return data['cdName'] ??
          data['lhName'] ??
          data['knName'] ??
          data['bcName'] ??
          data['lvName'] ??
          data['vtName'] ??
          data['name'] ??
          "Không xác định";
    } catch (e) {
      debugPrint("Lỗi tải tên $endpoint ID $id: $e");
      return "Không tải được";
    }
  }

  Future<JobDetailModel> fetchJobAndDetails() async {
    try {
      final response = await dio.get('/api/TinTuyenDung/${widget.jobId}');
      debugPrint("=== CHI TIẾT TIN TUYỂN DỤNG ID: ${widget.jobId} ===");
      debugPrint("Response đầy đủ: ${response.data}");

      final rawData = response.data is Map ? response.data : null;
      if (rawData == null) throw Exception("Response không phải JSON");

      final jobJson = rawData['data'] ?? rawData;
      if (jobJson == null || jobJson.isEmpty) {
        throw Exception("Không tìm thấy dữ liệu tin tuyển dụng");
      }

      final job = JobDetailModel.fromJson(jobJson);

      final results = await Future.wait([
        fetchName("LoaiHinh", job.loaihinhID),
        fetchName("ChucDanh", job.chucdanhID),
        fetchName("KinhNghiem", job.kinhnghiemID),
        fetchName("BangCap", job.bangcapID),
        fetchName("LinhVuc", job.linhvucIID),
        fetchName("ViTri", job.vitriID),
      ], eagerError: false);

      job.loaiHinhName = results[0];
      job.chucDanhName = results[1];
      job.kinhNghiemName = results[2];
      job.bangCapName = results[3];
      job.linhVucName = results[4];
      job.viTriName = results[5];

      return job;
    } catch (e) {
      debugPrint("LỖI CHI TIẾT: $e");
      rethrow;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Chi tiết việc làm"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: FutureBuilder<JobDetailModel>(
        future: futureJob,
        builder: (context, snapshot) {
          // DÙ CÓ LỖI HAY KHÔNG TẢI ĐƯỢC → VẪN HIỂN THỊ ĐƯỢC NHỜ TÊN TỪ KẾT QUẢ LỌC
          JobDetailModel job;

          if (snapshot.hasData) {
            job = snapshot.data!;
          } else {
            // DÙNG DỮ LIỆU GIẢ + TÊN TỪ KẾT QUẢ LỌC
            job = JobDetailModel(
              ttdid: widget.jobId,
              tieuDe: "Đang tải chi tiết...",
              mieuTa: "Không thể tải chi tiết công việc. Vui lòng thử lại sau.",
              yeuCau: "",
              tuoi: 0,
              ngayDang: DateTime.now(),
              hanNop: DateTime.now().add(const Duration(days: 7)),
              ntdName: "Công ty",
              loaiHinhName: widget.initialLoaiHinh ?? "Không xác định",
              chucDanhName: widget.initialChucDanh ?? "Không xác định",
              kinhNghiemName: widget.initialKinhNghiem ?? "Không yêu cầu",
              bangCapName: widget.initialBangCap ?? "Không yêu cầu",
              linhVucName: widget.initialLinhVuc ?? "Không xác định",
              viTriName: widget.initialViTri ?? "Toàn quốc",
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Logo + Công ty
                Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: job.logo != null && job.logo!.trim().isNotEmpty
                          ? Image.network(
                              job.logo!,
                              width: 80,
                              height: 80,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => const Icon(Icons.business, size: 50),
                            )
                          : const Icon(Icons.business, size: 80),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            job.ntdName,
                            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(job.tieuDe, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                const Divider(height: 32),

                // Thông tin chi tiết
                _buildInfoRow("Hình thức", job.loaiHinhName),
                _buildInfoRow("Chức danh", job.chucDanhName),
                _buildInfoRow("Kinh nghiệm", job.kinhNghiemName),
                _buildInfoRow("Bằng cấp", job.bangCapName),
                _buildInfoRow("Lĩnh vực", job.linhVucName),
                _buildInfoRow("Vị trí", job.viTriName),
                _buildInfoRow("Độ tuổi", job.tuoi > 0 ? "${job.tuoi} tuổi" : "Không yêu cầu"),
                _buildInfoRow("Hạn nộp", "${job.hanNop.day}/${job.hanNop.month}/${job.hanNop.year}"),

                const Divider(height: 32),
                const Text("Mô tả công việc", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(job.mieuTa.isNotEmpty ? job.mieuTa : "Chưa có mô tả", style: const TextStyle(fontSize: 16, height: 1.5)),

                const SizedBox(height: 20),
                const Text("Yêu cầu ứng viên", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(job.yeuCau.isNotEmpty ? job.yeuCau : "Chưa có yêu cầu", style: const TextStyle(fontSize: 16, height: 1.5)),

                const SizedBox(height: 40),
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton.icon(
                    onPressed: () async {
                      final result = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ApplyJobScreen(
                            tinTuyenDungId: widget.jobId,
                            tieuDeTin: job.tieuDe,
                            tenCongTy: job.ntdName,
                          ),
                        ),
                      );
                      if (result == true && mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Đã nộp đơn thành công!"),
                            backgroundColor: Colors.green,
                          ),
                        );
                      }
                    },
                    icon: const Icon(Icons.send),
                    label: const Text("Ứng tuyển ngay", style: TextStyle(fontSize: 18)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 16)),
          Flexible(
            child: Text(
              value,
              style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 16),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }
}