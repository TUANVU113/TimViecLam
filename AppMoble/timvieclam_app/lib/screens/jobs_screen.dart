// lib/screens/jobs_screen.dart
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import '../models/job_model.dart';
import 'job_detail_screen.dart';

class JobsScreen extends StatefulWidget {
  final String keyword;
  final int? loaiHinhId;
  final int? chucDanhId;
  final int? kinhNghiemId;
  final int? bangCapId;
  final int? linhVucId;
  final int? viTriId;

  const JobsScreen({
    super.key,
    this.keyword = "",
    this.loaiHinhId,
    this.chucDanhId,
    this.kinhNghiemId,
    this.bangCapId,
    this.linhVucId,
    this.viTriId,
  });

  @override
  State<JobsScreen> createState() => _JobsScreenState();
}

class _JobsScreenState extends State<JobsScreen> {
  late Future<List<JobModel>> _futureJobs;

  @override
  void initState() {
    super.initState();
    _futureJobs = _fetchJobs();
  }

  @override
  void didUpdateWidget(covariant JobsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);

    final bool shouldReload =
        oldWidget.keyword != widget.keyword ||
        oldWidget.loaiHinhId != widget.loaiHinhId ||
        oldWidget.chucDanhId != widget.chucDanhId ||
        oldWidget.kinhNghiemId != widget.kinhNghiemId ||
        oldWidget.bangCapId != widget.bangCapId ||
        oldWidget.linhVucId != widget.linhVucId ||
        oldWidget.viTriId != widget.viTriId;

    if (shouldReload && mounted) {
      setState(() {
        _futureJobs = _fetchJobs();
      });
    }
  }

  Future<List<JobModel>> _fetchJobs() async {
    final dio = Dio();
    dio.options.baseUrl = "http://10.0.3.2:5071";

    final bool hasFilter = widget.keyword.trim().isNotEmpty ||
        widget.loaiHinhId != null ||
        widget.chucDanhId != null ||
        widget.kinhNghiemId != null ||
        widget.bangCapId != null ||
        widget.linhVucId != null ||
        widget.viTriId != null;

    try {
      if (!hasFilter) {
        final response = await dio.get('/api/TinTuyenDung/list');
        return (response.data['data'] as List? ?? [])
            .map((e) => JobModel.fromJson(e))
            .toList();
      }

      final Map<String, dynamic> body = {
        "page": 1,
        "pageSize": 50,
      };

      if (widget.keyword.trim().isNotEmpty) {
        body["keyword"] = widget.keyword.trim();
      }
      if (widget.loaiHinhId != null) body["loaiHinhId"] = widget.loaiHinhId;
      if (widget.chucDanhId != null) body["chucDanhId"] = widget.chucDanhId;
      if (widget.kinhNghiemId != null) body["kinhNghiemId"] = widget.kinhNghiemId;
      if (widget.bangCapId != null) body["bangCapId"] = widget.bangCapId;
      if (widget.linhVucId != null) body["linhVucId"] = widget.linhVucId;
      if (widget.viTriId != null) body["viTriId"] = widget.viTriId;

      debugPrint("Gửi API search với body: $body");

      final response = await dio.post('/api/find/search', data: body);

      return (response.data['data'] as List? ?? [])
          .map((e) => JobModel.fromJson(e))
          .toList();
    } catch (e) {
      debugPrint("Lỗi tìm kiếm: $e");
      return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tìm việc làm"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: FutureBuilder<List<JobModel>>(
        future: _futureJobs,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: Colors.blue));
          }

          final jobs = snapshot.data ?? [];

          if (jobs.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.search_off, size: 80, color: Colors.grey),
                  SizedBox(height: 16),
                  Text("Không tìm thấy việc làm nào", style: TextStyle(fontSize: 18)),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: jobs.length,
            itemBuilder: (context, index) {
              final job = jobs[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  onTap: () {
                    // LẤY ID CHUẨN: khi lọc thì dùng "id", không lọc thì dùng "ttdid"
                    final int realJobId = job.id ?? job.ttdid ?? 0;

                    if (realJobId <= 0) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Không thể mở chi tiết tin này")),
                      );
                      return;
                    }

                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => JobDetailScreen(
                          jobId: realJobId,
                          // TRUYỀN TÊN SẴN CÓ KHI LỌC (để hiển thị ngay, không cần gọi API phụ)
                          initialLoaiHinh: job.loaiHinh,
                          initialChucDanh: job.chucDanh,
                          initialKinhNghiem: job.kinhNghiem,
                          initialBangCap: job.bangCap,
                          initialLinhVuc: job.linhVuc,
                          initialViTri: job.viTri,
                        ),
                      ),
                    );
                  },
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: job.logo != null && job.logo!.trim().isNotEmpty
                        ? Image.network(
                            job.logo!,
                            width: 60,
                            height: 60,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              width: 60,
                              height: 60,
                              color: Colors.grey[300],
                              child: const Icon(Icons.business, color: Colors.grey),
                            ),
                          )
                        : Container(
                            width: 60,
                            height: 60,
                            color: Colors.grey[300],
                            child: const Icon(Icons.business, color: Colors.grey),
                          ),
                  ),
                  title: Text(
                    job.tieuDe,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                          job.ctName ?? job.tenCongTy ?? "",
                          style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.w600),
                        ),
                      const SizedBox(height: 4),
                      Text(
                        job.mieuTa ?? "Chưa có mô tả",
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: Colors.grey[700]),
                      ),
                    ],
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 18, color: Colors.grey),
                ),
              );
            },
          );
        },
      ),
    );
  }
}