// // lib/screens/list_cv_screen.dart
// import 'package:flutter/material.dart';
// import '../services/api_service.dart';

// class ListCVScreen extends StatefulWidget {
//   const ListCVScreen({super.key});
//   @override
//   State<ListCVScreen> createState() => _ListCVScreenState();
// }

// class _ListCVScreenState extends State<ListCVScreen> {
//   List<dynamic> cvList = [];
//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     _loadCVList();
//   }

//   Future<void> _loadCVList() async {
//     try {
//       final data = await ApiService.getDanhSachCV();
//       setState(() {
//         cvList = data;
//         isLoading = false;
//       });
//     } catch (e) {
//     if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text("Lỗi: $e"), backgroundColor: Colors.red),
//         );
//         setState(() => isLoading = false);
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Danh sách CV của tôi"),
//         backgroundColor: Colors.blue,
//         foregroundColor: Colors.white,
//       ),
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : cvList.isEmpty
//               ? const Center(
//                   child: Text(
//                     "Chưa có CV nào\nBấm nút + để tạo CV nhanh!",
//                     textAlign: TextAlign.center,
//                     style: TextStyle(fontSize: 18, color: Colors.grey),
//                   ),
//                 )
//               : ListView.builder(
//                   padding: const EdgeInsets.all(12),
//                   itemCount: cvList.length,
//                   itemBuilder: (ctx, i) {
//                     final cv = cvList[i];
//                     final avatarUrl = cv['Avata'] != null
//                         ? "${ApiService.baseUrl}${cv['Avata']}"
//                         : null;

//                     return Card(
//                       elevation: 6,
//                       margin: const EdgeInsets.symmetric(vertical: 10),
//                       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
//                       child: ListTile(
//                         leading: CircleAvatar(
//                           radius: 30,
//                           backgroundImage: avatarUrl != null
//                               ? NetworkImage(avatarUrl)
//                               : const AssetImage("assets/avatar_default.png") as ImageProvider,
//                           onBackgroundImageError: (_, __) {},
//                           child: avatarUrl == null ? const Icon(Icons.person, size: 30) : null,
//                         ),
//                         title: Text(
//                           cv['HoSoName'] ?? "CV không tên",
//                           style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
//                         ),
//                         subtitle: Text(
//                           cv['TenUngVien'] ?? "",
//                           style: const TextStyle(fontSize: 16),
//                         ),
//                         trailing: const Icon(Icons.arrow_forward_ios, color: Colors.blue),
//                         onTap: () {
//                           // Có thể mở chi tiết CV sau này
//                           ScaffoldMessenger.of(context).showSnackBar(
//                             SnackBar(content: Text("CV: ${cv['HoSoName']}")),
//                           );
//                         },
//                       ),
//                     );
//                   },
//                 ),
//       floatingActionButton: FloatingActionButton(
//         backgroundColor: Colors.red,
//         child: const Icon(Icons.add, color: Colors.white, size: 30),
//         onPressed: () async {
//           final result = await Navigator.pushNamed(context, '/create_cv_nhanh');
//           if (result == true) {
//             _loadCVList(); // Refresh lại danh sách sau khi tạo thành công
//           }
//         },
//       ),
//     );
//   }
// }