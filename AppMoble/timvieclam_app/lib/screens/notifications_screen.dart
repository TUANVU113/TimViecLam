// lib/screens/notifications_screen.dart
import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'package:intl/intl.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  late Future<List<NotificationItem>> _notificationsFuture;

  @override
  void initState() {
    super.initState();
    _notificationsFuture = _loadNotifications();
  }

  Future<List<NotificationItem>> _loadNotifications() async {
  try {
    // DÙNG HÀM CÓ SẴN – KHÔNG CÒN LỖI DIO NỮA!!!
    return await ApiService.getMyNotifications();
  } catch (e) {
    throw Exception("Không thể tải thông báo: $e");
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          "Thông báo",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        backgroundColor: Colors.orange.shade700,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.mark_chat_read),
            onPressed: () {
              // Có thể thêm chức năng đánh dấu tất cả đã đọc sau
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Đã đánh dấu tất cả là đã đọc")),
              );
            },
          ),
        ],
      ),
      body: FutureBuilder<List<NotificationItem>>(
        future: _notificationsFuture,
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
                  Icon(Icons.notification_important, size: 80, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text("Không thể tải thông báo", style: TextStyle(color: Colors.grey[700], fontSize: 18)),
                  const SizedBox(height: 8),
                  ElevatedButton.icon(
                    onPressed: () async {
                      setState(() {}); // giữ loading
                      _notificationsFuture = _loadNotifications();
                      setState(() {}); // cập nhật lại UI
                    },
                    icon: const Icon(Icons.refresh),
                    label: const Text("Thử lại"),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                  ),
                ],
              ),
            );
          }

          final notifications = snapshot.data!;
          if (notifications.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.notifications_off, size: 100, color: Colors.grey[400]),
                  const SizedBox(height: 24),
                  Text(
                    "Chưa có thông báo nào",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Colors.grey[800]),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "Khi có tin tức mới, chúng tôi sẽ thông báo ngay!",
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
              onRefresh: () async {
                setState(() {});
                await _loadNotifications(); // chờ xong
                if (mounted) setState(() {}); // chỉ cập nhật nếu còn sống
              },
            color: Colors.orange,
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 100),
              itemCount: notifications.length,
              itemBuilder: (context, index) {
                final noti = notifications[index];
                final isUnread = !noti.daXem;

                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: isUnread ? Colors.orange.shade50 : Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isUnread ? Colors.orange.shade300 : Colors.grey.shade200,
                      width: isUnread ? 1.5 : 1,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(isUnread ? 0.08 : 0.04),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    leading: Stack(
                      children: [
                        CircleAvatar(
                          radius: 28,
                          backgroundColor: isUnread ? Colors.orange.shade600 : Colors.grey.shade300,
                          child: Icon(
                            _getNotiIcon(noti.noiDung),
                            color: Colors.white,
                            size: 28,
                          ),
                        ),
                        if (isUnread)
                          Positioned(
                            right: 0,
                            top: 0,
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: const BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                              ),
                              child: const Text(
                                "!",
                                style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                      ],
                    ),
                    title: Text(
                      noti.noiDung,
                      style: TextStyle(
                        fontWeight: isUnread ? FontWeight.bold : FontWeight.w600,
                        fontSize: 16,
                        color: isUnread ? Colors.black87 : Colors.black54,
                      ),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(
                        noti.ngayBao,
                        style: TextStyle(color: Colors.grey[600], fontSize: 13),
                      ),
                    ),
                    trailing: isUnread
                        ? Container(
                            width: 12,
                            height: 12,
                            decoration: const BoxDecoration(
                              color: Colors.orange,
                              shape: BoxShape.circle,
                            ),
                          )
                        : null,
                    onTap: () {
                      // Có thể đánh dấu đã đọc sau này
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Thông báo: ${noti.noiDung}"),
                          backgroundColor: Colors.orange.shade600,
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }

  IconData _getNotiIcon(String content) {
    if (content.toLowerCase().contains("duyệt") || content.contains("thành công")) {
      return Icons.check_circle;
    }
    if (content.contains("mời phỏng vấn") || content.contains("lịch hẹn")) {
      return Icons.schedule;
    }
    if (content.contains("từ chối") || content.contains("không đạt")) {
      return Icons.cancel;
    }
    if (content.contains("mới") || content.contains("cập nhật")) {
      return Icons.campaign;
    }
    return Icons.notifications_active;
  }
}

// MODEL THÔNG BÁO
class NotificationItem {
  final int thongBaoId;
  final String noiDung;
  final String ngayBao;
  final bool daXem;

  NotificationItem({
    required this.thongBaoId,
    required this.noiDung,
    required this.ngayBao,
    required this.daXem,
  });

  factory NotificationItem.fromJson(Map<String, dynamic> json) {
    return NotificationItem(
      thongBaoId: json['thongBaoId'] ?? json['ThongBaoId'] ?? 0,
      noiDung: json['noiDung'] ?? json['NoiDung'] ?? "Có thông báo mới",
      ngayBao: json['ngayBao'] ?? json['NgayBao'] ?? "Không rõ",
      daXem: json['daXem'] == true || json['DaXem'] == true,
    );
  }
}