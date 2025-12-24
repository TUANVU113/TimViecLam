// lib/screens/edit_cv_nhanh_screen.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../services/api_service.dart';

class EditCVNhanhScreen extends StatefulWidget {
  final int hoSoId;
  final Map<String, dynamic> initialData;

  const EditCVNhanhScreen({super.key, required this.hoSoId, required this.initialData});

  @override
  State<EditCVNhanhScreen> createState() => _EditCVNhanhScreenState();
}

class _EditCVNhanhScreenState extends State<EditCVNhanhScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _tenHoSoCtrl;
  late TextEditingController _tenUngVienCtrl;
  late TextEditingController _phoneCtrl;
  late TextEditingController _emailCtrl;
  late TextEditingController _hocVanCtrl;
  late TextEditingController _mucTieuCtrl;
  late TextEditingController _kyNangCtrl;
  late TextEditingController _chucChiCtrl;
  int? _mucLuong;
  int? _namKinhNghiemId;
  int? _chucDanhId;
  int? _linhVucId;
  int? _loaiHinhId;
  int? _viTriId;

  File? _avatarFile;
  String? _currentAvatarUrl;
  bool _isLoading = false;

  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    final data = widget.initialData;
    _tenHoSoCtrl = TextEditingController(text: data['hoSoName'] ?? '');
    _tenUngVienCtrl = TextEditingController(text: data['tenUngVien'] ?? '');
    _phoneCtrl = TextEditingController(text: data['phoneHoSo'] ?? '');
    _emailCtrl = TextEditingController(text: data['mailHoSo'] ?? '');
    _hocVanCtrl = TextEditingController(text: data['hocVan'] ?? '');
    _mucTieuCtrl = TextEditingController(text: data['mucTieu'] ?? '');
    _kyNangCtrl = TextEditingController(text: data['kyNang'] ?? '');
    _chucChiCtrl = TextEditingController(text: data['chucChi'] ?? '');
    _mucLuong = data['mucLuong'];
    _namKinhNghiemId = data['namKinhNghiemID'];
    _chucDanhId = data['chucDanhID'];
    _linhVucId = data['linhVucID'];
    _loaiHinhId = data['loaiHinhLamViecID'];
    _viTriId = data['viTriLamViecID'];

    final rawAvatar = data['avata'] ?? data['Avata'];
    if (rawAvatar != null) {
      final fileName = rawAvatar.toString().split('/').last;
      _currentAvatarUrl = "${ApiService.baseUrl}api/Upload/$fileName";
    }
  }

  Future<void> _pickImage() async {
    final picked = await _picker.pickImage(source: ImageSource.gallery, imageQuality: 80);
    if (picked != null) {
      setState(() => _avatarFile = File(picked.path));
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    try {
      await ApiService.capNhatHoSo(
        hoSoId: widget.hoSoId,
        tenHoSo: _tenHoSoCtrl.text,
        tenUngVien: _tenUngVienCtrl.text,
        phoneHoSo: _phoneCtrl.text,
        mailHoSo: _emailCtrl.text,
        hocVan: _hocVanCtrl.text,
        namKinhNghiemId: _namKinhNghiemId,
        mucLuong: _mucLuong,
        chucDanhId: _chucDanhId,
        loaiHinhLamViecId: _loaiHinhId,
        linhVucId: _linhVucId,
        viTriLamViecId: _viTriId,
        mucTieu: _mucTieuCtrl.text,
        kyNang: _kyNangCtrl.text,
        chucChi: _chucChiCtrl.text,
        avatarFile: _avatarFile,
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Cập nhật CV thành công!"), backgroundColor: Colors.green),
        );
        Navigator.pop(context, true); // Quay lại và báo cần reload
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Lỗi: $e"), backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Chỉnh sửa CV nhanh"),
        backgroundColor: Colors.orange.shade700,
        foregroundColor: Colors.white,
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // Avatar
              GestureDetector(
                onTap: _pickImage,
                child: CircleAvatar(
                  radius: 60,
                  backgroundImage: _avatarFile != null
                      ? FileImage(_avatarFile!)
                      : _currentAvatarUrl != null
                          ? NetworkImage(_currentAvatarUrl!) as ImageProvider
                          : null,
                  child: _avatarFile == null && _currentAvatarUrl == null
                      ? const Icon(Icons.add_a_photo, size: 50)
                      : null,
                ),
              ),
              const SizedBox(height: 8),
              const Text("Nhấn để đổi ảnh đại diện", style: TextStyle(color: Colors.grey)),

              const SizedBox(height: 20),
              TextFormField(controller: _tenHoSoCtrl, decoration: const InputDecoration(labelText: "Tên hồ sơ *"), validator: (v) => v!.isEmpty ? "Bắt buộc" : null),
              TextFormField(controller: _tenUngVienCtrl, decoration: const InputDecoration(labelText: "Họ tên *"), validator: (v) => v!.isEmpty ? "Bắt buộc" : null),
              TextFormField(controller: _phoneCtrl, decoration: const InputDecoration(labelText: "Số điện thoại *"), keyboardType: TextInputType.phone, validator: (v) => v!.isEmpty ? "Bắt buộc" : null),
              TextFormField(controller: _emailCtrl, decoration: const InputDecoration(labelText: "Email *"), keyboardType: TextInputType.emailAddress, validator: (v) => v!.isEmpty ? "Bắt buộc" : null),
              TextFormField(controller: _hocVanCtrl, decoration: const InputDecoration(labelText: "Học vấn"), maxLines: 3),

              // Dropdowns (giống create_cv_nhanh_screen.dart – bạn copy phần này từ file cũ vào nhé)
              // ... (tạm bỏ qua để ngắn, bạn copy từ file tạo CV nhanh cũ)

              const SizedBox(height: 20),
              TextFormField(controller: _mucTieuCtrl, decoration: const InputDecoration(labelText: "Mục tiêu nghề nghiệp"), maxLines: 4),
              TextFormField(controller: _kyNangCtrl, decoration: const InputDecoration(labelText: "Kỹ năng"), maxLines: 4),
              TextFormField(controller: _chucChiCtrl, decoration: const InputDecoration(labelText: "Chứng chỉ"), maxLines: 3),

              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _submit,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.orange.shade700),
                  child: _isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text("CẬP NHẬT CV", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}