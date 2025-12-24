// lib/screens/personal_info_screen.dart
import 'package:flutter/material.dart';
import '../services/api_service.dart';

class PersonalInfoScreen extends StatefulWidget {
  const PersonalInfoScreen({super.key});

  @override
  State<PersonalInfoScreen> createState() => _PersonalInfoScreenState();
}

class _PersonalInfoScreenState extends State<PersonalInfoScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  final _hoTenCtrl = TextEditingController();
  final _sdtCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _cccdCtrl = TextEditingController();
  final _diaChiCtrl = TextEditingController();
  final _noiSinhCtrl = TextEditingController();
  final _tinhCtrl = TextEditingController();
  final _huyenCtrl = TextEditingController();

  String _gioiTinh = "Nam";
  DateTime? _ngaySinh;
  String _quocGia = "Việt Nam";

  Future<void> _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(1995),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );
    if (picked != null) setState(() => _ngaySinh = picked);
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (_ngaySinh == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Vui lòng chọn ngày sinh!"), backgroundColor: Colors.red),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      await ApiService.createThongTinCaNhan(
        hoVaTen: _hoTenCtrl.text.trim(),
        gioiTinh: _gioiTinh,
        ngaySinh: _ngaySinh!,
        sdt: _sdtCtrl.text.trim(),
        email: _emailCtrl.text.trim(),
        quocGia: _quocGia,
        tinh: _tinhCtrl.text.trim(),
        huyen: _huyenCtrl.text.trim(),
        diaChi: _diaChiCtrl.text.trim(),
        cccd: _cccdCtrl.text.trim(),
        noiSinh: _noiSinhCtrl.text.trim(),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Thêm thông tin cá nhân thành công!"), backgroundColor: Colors.green),
      );
      Navigator.pop(context, true);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString()), backgroundColor: Colors.red),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Thêm thông tin cá nhân"), backgroundColor: Colors.blue, foregroundColor: Colors.white),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(controller: _hoTenCtrl, decoration: const InputDecoration(labelText: "Họ và tên *", border: OutlineInputBorder()), validator: (v) => v!.isEmpty ? "Bắt buộc" : null),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(value: _gioiTinh, items: ["Nam", "Nữ", "Khác"].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(), onChanged: (v) => setState(() => _gioiTinh = v!), decoration: const InputDecoration(labelText: "Giới tính *", border: OutlineInputBorder())),
              const SizedBox(height: 12),
              InkWell(onTap: _selectDate, child: InputDecorator(decoration: const InputDecoration(labelText: "Ngày sinh *", border: OutlineInputBorder()), child: Text(_ngaySinh == null ? "Chọn ngày sinh" : _ngaySinh!.toString().split(' ')[0]))),
              const SizedBox(height: 12),
              TextFormField(controller: _sdtCtrl, keyboardType: TextInputType.phone, decoration: const InputDecoration(labelText: "Số điện thoại *", border: OutlineInputBorder()), validator: (v) => v!.isEmpty ? "Bắt buộc" : null),
              const SizedBox(height: 12),
              TextFormField(controller: _emailCtrl, keyboardType: TextInputType.emailAddress, decoration: const InputDecoration(labelText: "Email *", border: OutlineInputBorder()), validator: (v) => v!.isEmpty ? "Bắt buộc" : null),
              const SizedBox(height: 12),
              TextFormField(controller: _cccdCtrl, decoration: const InputDecoration(labelText: "CCCD/CMND *", border: OutlineInputBorder()), validator: (v) => v!.isEmpty ? "Bắt buộc" : null),
              const SizedBox(height: 12),
              TextFormField(controller: _noiSinhCtrl, decoration: const InputDecoration(labelText: "Nơi sinh *", border: OutlineInputBorder()), validator: (v) => v!.isEmpty ? "Bắt buộc" : null),
              const SizedBox(height: 12),
              TextFormField(controller: _tinhCtrl, decoration: const InputDecoration(labelText: "Tỉnh/Thành phố *", border: OutlineInputBorder()), validator: (v) => v!.isEmpty ? "Bắt buộc" : null),
              const SizedBox(height: 12),
              TextFormField(controller: _huyenCtrl, decoration: const InputDecoration(labelText: "Quận/Huyện *", border: OutlineInputBorder()), validator: (v) => v!.isEmpty ? "Bắt buộc" : null),
              const SizedBox(height: 12),
              TextFormField(controller: _diaChiCtrl, decoration: const InputDecoration(labelText: "Địa chỉ chi tiết *", border: OutlineInputBorder()), validator: (v) => v!.isEmpty ? "Bắt buộc" : null),
              const SizedBox(height: 30),
              SizedBox(width: double.infinity, height: 55, child: ElevatedButton(onPressed: _isLoading ? null : _submit, style: ElevatedButton.styleFrom(backgroundColor: Colors.blue), child: _isLoading ? const CircularProgressIndicator(color: Colors.white) : const Text("LƯU THÔNG TIN", style: TextStyle(fontSize: 18, color: Colors.white)))),
            ],
          ),
        ),
      ),
    );
  }
}