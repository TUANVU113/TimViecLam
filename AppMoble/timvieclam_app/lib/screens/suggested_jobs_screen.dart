// lib/screens/suggested_jobs_screen.dart
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'job_detail_screen.dart';
import '../services/api_service.dart';
import 'package:timvieclam_app/models/suggested_job_model.dart';



class SuggestedJobsScreen extends StatefulWidget {
  const SuggestedJobsScreen({super.key});

  @override
  State<SuggestedJobsScreen> createState() => _SuggestedJobsScreenState();
}

class _SuggestedJobsScreenState extends State<SuggestedJobsScreen> {
  late Future<List<SuggestedJob>> futureJobs;

  @override
  void initState() {
    super.initState();
    futureJobs = ApiService.getSuggestedJobs();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Gợi ý cho bạn"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        elevation: 4,
      ),
      body: FutureBuilder<List<SuggestedJob>>(
        future: futureJobs,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: Colors.deepPurple));
          }

          final jobs = snapshot.data ?? [];

          if (jobs.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.sentiment_dissatisfied, size: 80, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  const Text("Chưa có gợi ý phù hợp", style: TextStyle(fontSize: 18)),
                  const Text("Hãy tạo hồ sơ để nhận gợi ý tốt hơn!", style: TextStyle(color: Colors.grey)),
                ],
              ),
            );
          }

         return ListView.builder(
  padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
  itemCount: jobs.length,
  itemBuilder: (context, index) {
    final job = jobs[index];

    // MÀU NỀN VÀ MÀU CHỮNG THEO % PHÙ HỢP
    final bool isSuperHot = job.phuHop >= 98;
    final bool isHot = job.phuHop >= 95;
    final Color bgColor = isSuperHot
        ? Colors.red.shade50
        : isHot
            ? Colors.orange.shade50
            : Colors.green.shade50;
    final Color textColor = isSuperHot
        ? Colors.red.shade800
        : isHot
            ? Colors.orange.shade800
            : Colors.green.shade800;

              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Card(
                  elevation: 8,
                  shadowColor: Colors.deepPurple.withOpacity(0.2),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => JobDetailScreen(jobId: job.tinId)),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          // Avatar % phù hợp
                          CircleAvatar(
                            radius: 34,
                            backgroundColor: Colors.deepPurple.shade100,
                            child: Text(
                              "${job.phuHop.toStringAsFixed(0)}%",
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.deepPurple,
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),

                          // Thông tin chính
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  job.tieuDe,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  job.congTy,
                                  style: TextStyle(
                                    fontSize: 15,
                                    color: Colors.deepPurple.shade700,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    const Icon(Icons.calendar_today, size: 16, color: Colors.grey),
                                    const SizedBox(width: 6),
                                    Text(
                                      "Hạn nộp: ${job.hanNop}",
                                      style: const TextStyle(fontSize: 14, color: Colors.grey),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          // Tag % phù hợp bên phải (không bị tràn nữa)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                            decoration: BoxDecoration(
                              color: bgColor,
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: textColor.withOpacity(0.3)),
                            ),
                            child: Text(
                              "Phù hợp\n${job.phuHop.toStringAsFixed(1)}%",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: textColor,
                                height: 1.2,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}