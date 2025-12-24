// lib/screens/create_cv_nhanh_screen.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../services/api_service.dart';

class CreateCVNhanhScreen extends StatefulWidget {
  const CreateCVNhanhScreen({super.key});
  @override
  State<CreateCVNhanhScreen> createState() => _CreateCVNhanhScreenState();
}

class _CreateCVNhanhScreenState extends State<CreateCVNhanhScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  // Controllers – ĐÃ DỌN SẠCH, CHỈ CÒN NHỮNG TRƯỜNG CẦN THIẾT
  final _tenHoSoCtrl = TextEditingController();
  final _tenUngVienCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _hocVanCtrl = TextEditingController();
  final _mucTieuCtrl = TextEditingController();
  final _kyNangCtrl = TextEditingController();
  final _chucChiCtrl = TextEditingController();     // ← Đây chính là "Chứng chỉ / Chức chỉ" trong DB
  final _mucLuongCtrl = TextEditingController();

  File? _avatarFile;
  String? _avatarPreview;

  // Dropdown
  int? _namKinhNghiemID;
  int? _chucDanhID;
  int? _loaiHinhLamViecID;
  int? _linhVucID;
  int? _viTriLamViecID;

  List<dynamic> _chucDanhList = [];
  List<dynamic> _kinhNghiemList = [];
  List<dynamic> _linhVucList = [];
  List<dynamic> _loaiHinhList = [];
  List<dynamic> _viTriList = [];

  final picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _loadDropdownData();
  }

  Future<void> _loadDropdownData() async {
    try {
      final results = await Future.wait([
        ApiService.getChucDanhList(),
        ApiService.getKinhNghiemList(),
        ApiService.getLinhVucList(),
        ApiService.getLoaiHinhLamViecList(),
        ApiService.getViTriLamViecList(),
      ]);

      if (!mounted) return;
      setState(() {
        _chucDanhList = results[0];
        _kinhNghiemList = results[1];
        _linhVucList = results[2];
        _loaiHinhList = results[3];
        _viTriList = results[4];

        // Tự động chọn giá trị đầu tiên
        if (_chucDanhList.isNotEmpty) _chucDanhID = _getId(_chucDanhList[0], 'cdid');
        if (_kinhNghiemList.isNotEmpty) _namKinhNghiemID = _getId(_kinhNghiemList[0], 'knid');
        if (_loaiHinhList.isNotEmpty) _loaiHinhLamViecID = _getId(_loaiHinhList[0], 'lhid');
        if (_linhVucList.isNotEmpty) _linhVucID = _getId(_linhVucList[0], 'lvid');
        if (_viTriList.isNotEmpty) _viTriLamViecID = _getId(_viTriList[0], 'vtid');
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Lỗi tải dữ liệu: $e")));
      }
    }
  }

  int _getId(dynamic item, String key) {
    final val = item[key] ?? item['id'];
    return val is int ? val : int.tryParse(val.toString()) ?? 1;
  }

  Future<void> _pickImage() async {
    final picked = await picker.pickImage(source: ImageSource.gallery, imageQuality: 80);
    if (picked != null) {
      setState(() {
        _avatarFile = File(picked.path);
        _avatarPreview = picked.path;
      });
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (_namKinhNghiemID == null || _chucDanhID == null || _loaiHinhLamViecID == null || _linhVucID == null || _viTriLamViecID == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Vui lòng chọn đầy đủ thông tin dropdown!")));
      return;
    }

    setState(() => _isLoading = true);
    try {
      await ApiService.taoCVNhanh(
        tenHoSo: _tenHoSoCtrl.text.trim(),
        tenUngVien: _tenUngVienCtrl.text.trim(),
        phone: _phoneCtrl.text.trim(),
        email: _emailCtrl.text.trim(),
        hocVan: _hocVanCtrl.text.trim(),
        mucTieu: _mucTieuCtrl.text.trim(),
        kyNang: _kyNangCtrl.text.trim(),
        chucChi: _chucChiCtrl.text.trim(), // ← ĐÚNG CHÍNH XÁC: trường ChucChi trong DB
        namKinhNghiemID: _namKinhNghiemID.toString(),
        mucLuong: _mucLuongCtrl.text.isEmpty ? "0" : _mucLuongCtrl.text.trim(),
        chucDanhID: _chucDanhID.toString(),
        loaiHinhLamViecID: _loaiHinhLamViecID.toString(),
        linhVucID: _linhVucID.toString(),
        viTriLamViecID: _viTriLamViecID.toString(),
        avatarFile: _avatarFile,
      );

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("TẠO CV THÀNH CÔNG!"), backgroundColor: Colors.green),
      );
      Navigator.pop(context, true);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Lỗi: $e"), backgroundColor: Colors.red));
      }
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tạo CV Nhanh"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Avatar
              GestureDetector(
                onTap: _pickImage,
                child: CircleAvatar(
                  radius: 60,
                  backgroundColor: Colors.grey[200],
                  backgroundImage: _avatarPreview != null ? FileImage(File(_avatarPreview!)) : null,
                  child: _avatarPreview == null ? const Icon(Icons.camera_alt, size: 50, color: Colors.grey) : null,
                ),
              ),
              const SizedBox(height: 20),

              // Thông tin cơ bản
              TextFormField(controller: _tenHoSoCtrl, decoration: const InputDecoration(labelText: "Tên CV *"), validator: (v) => v!.isEmpty ? "Bắt buộc" : null),
              const SizedBox(height: 12),
              TextFormField(controller: _tenUngVienCtrl, decoration: const InputDecoration(labelText: "Họ và tên *"), validator: (v) => v!.isEmpty ? "Bắt buộc" : null),
              TextFormField(controller: _phoneCtrl, keyboardType: TextInputType.phone, decoration: const InputDecoration(labelText: "Số điện thoại")),
              TextFormField(controller: _emailCtrl, keyboardType: TextInputType.emailAddress, decoration: const InputDecoration(labelText: "Email")),

              const SizedBox(height: 20),

              // Dropdowns
              _buildDropdown("Kinh nghiệm", _kinhNghiemList, _namKinhNghiemID, (v) => setState(() => _namKinhNghiemID = v), "knName"),
              _buildDropdown("Chức danh", _chucDanhList, _chucDanhID, (v) => setState(() => _chucDanhID = v), "cdName"),
              _buildDropdown("Loại hình làm việc", _loaiHinhList, _loaiHinhLamViecID, (v) => setState(() => _loaiHinhLamViecID = v), "lhName"),
              _buildDropdown("Lĩnh vực", _linhVucList, _linhVucID, (v) => setState(() => _linhVucID = v), "lvName"),
              _buildDropdown("Vị trí mong muốn", _viTriList, _viTriLamViecID, (v) => setState(() => _viTriLamViecID = v), "vtName"),

              const SizedBox(height: 20),

              // Nội dung chi tiết
              TextFormField(controller: _hocVanCtrl, decoration: const InputDecoration(labelText: "Học vấn"), maxLines: 3),
              const SizedBox(height: 12),
              TextFormField(
                controller: _chucChiCtrl,
                decoration: const InputDecoration(
                  labelText: "Chứng chỉ",
                  hintText: "VD: TOEIC 900, Senior Developer, PMP, AWS Certified...",
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 12),
              TextFormField(controller: _mucTieuCtrl, decoration: const InputDecoration(labelText: "Mục tiêu"), maxLines: 4),
              const SizedBox(height: 12),
              TextFormField(controller: _kyNangCtrl, decoration: const InputDecoration(labelText: "Kỹ năng"), maxLines: 4),
              const SizedBox(height: 12),
              TextFormField(
                controller: _mucLuongCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "Mức lương mong muốn (triệu VND, ví dụ: 15)"),
              ),

              const SizedBox(height: 30),

              // Nút tạo CV
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red, elevation: 5),
                  onPressed: _isLoading ? null : _submit,
                  child: _isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text("TẠO CV NGAY", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDropdown(String label, List<dynamic> items, int? selectedId, Function(int?) onChanged, String nameKey) {
    if (items.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            SizedBox(width: 12, height: 12, child: CircularProgressIndicator(strokeWidth: 2)),
            SizedBox(width: 12),
            Text("Đang tải dữ liệu..."),
          ],
        ),
      );
    }

    return DropdownButtonFormField<int>(
      value: selectedId,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      items: items.map((e) {
        final dynamic rawId = e['cdid'] ?? e['knid'] ?? e['lvid'] ?? e['lhid'] ?? e['vtid'] ?? e['id'];
        final int id = rawId is int ? rawId : int.tryParse(rawId.toString()) ?? 1;
        final String name = (e[nameKey] ?? "Không tên").toString();
        return DropdownMenuItem<int>(value: id, child: Text(name));
      }).toList(),
      onChanged: onChanged,
      validator: (v) => v == null ? "Vui lòng chọn $label" : null,
    );
  }
}