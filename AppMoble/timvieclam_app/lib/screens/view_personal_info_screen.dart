// lib/screens/view_personal_info_screen.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../services/api_service.dart';

class ViewPersonalInfoScreen extends StatefulWidget {
  const ViewPersonalInfoScreen({super.key});

  @override
  State<ViewPersonalInfoScreen> createState() => _ViewPersonalInfoScreenState();
}

class _ViewPersonalInfoScreenState extends State<ViewPersonalInfoScreen> {
  bool _isEditing = false;
  bool _isLoading = false;
  Map<String, dynamic>? _data;

  // Controller cho các trường chỉnh sửa
  final _hoVaTenCtrl = TextEditingController();
  final _sdtCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _cccdCtrl = TextEditingController();
  final _noiSinhCtrl = TextEditingController();
  final _diaChiCtrl = TextEditingController();
  final _huyenCtrl = TextEditingController();
  final _tinhCtrl = TextEditingController();
  final _quocGiaCtrl = TextEditingController();

  String? _gioiTinh = "Nam";
  DateTime? _ngaySinh;

  @override
  void dispose() {
    _hoVaTenCtrl.dispose();
    _sdtCtrl.dispose();
    _emailCtrl.dispose();
    _cccdCtrl.dispose();
    _noiSinhCtrl.dispose();
    _diaChiCtrl.dispose();
    _huyenCtrl.dispose();
    _tinhCtrl.dispose();
    _quocGiaCtrl.dispose();
    super.dispose();
  }

  // Gọi API cập nhật
  Future<void> _updateProfile() async {
    if (_ngaySinh == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Vui lòng chọn ngày sinh")),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      await ApiService.updateThongTinCaNhan(
        hoVaTen: _hoVaTenCtrl.text.trim(),
        gioiTinh: _gioiTinh!,
        ngaySinh: _ngaySinh!,
        sdt: _sdtCtrl.text.trim(),
        email: _emailCtrl.text.trim(),
        quocGia: _quocGiaCtrl.text.trim(),
        tinh: _tinhCtrl.text.trim(),
        huyen: _huyenCtrl.text.trim(),
        diaChi: _diaChiCtrl.text.trim(),
        cccd: _cccdCtrl.text.trim(),
        noiSinh: _noiSinhCtrl.text.trim(),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Cập nhật thông tin thành công!"),
          backgroundColor: Colors.green,
        ),
      );

      setState(() => _isEditing = false);
      // Reload lại dữ liệu
      setState(() {});
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Lỗi: $e"), backgroundColor: Colors.red),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  // Đổ dữ liệu vào controller khi có data load xong
  void _fillForm(Map<String, dynamic> data) {
    _hoVaTenCtrl.text = data["hoVaTen"] ?? "";
    _sdtCtrl.text = _getValue(data, ["sdt", "sDT", "SĐT"]) ?? "";
    _emailCtrl.text = _getValue(data, ["email", "mail"]) ?? "";
    _cccdCtrl.text = _getValue(data, ["cccd", "cCCD", "CCCD"]) ?? "";
    _noiSinhCtrl.text = _getValue(data, ["noiSinh", "noisinh"]) ?? "";
    _diaChiCtrl.text = data["diaChi"] ?? "";
    _huyenCtrl.text = data["huyen"] ?? "";
    _tinhCtrl.text = data["tinh"] ?? "";
    _quocGiaCtrl.text = _getValue(data, ["quocGia", "quocgia"]) ?? "Việt Nam";

    _gioiTinh = data["gioiTinh"] ?? "Nam";
    if (data["ngaySinh"] != null) {
      try {
        _ngaySinh = DateTime.parse(data["ngaySinh"]);
      } catch (e) {
        _ngaySinh = null;
      }
    }
  }

  String? _getValue(Map<String, dynamic> data, List<String> keys) {
    for (var key in keys) {
      if (data.containsKey(key) && data[key] != null) return data[key].toString();
    }
    return null;
  }

  @override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: const Text("Thông tin cá nhân"),
      backgroundColor: Colors.blue,
      foregroundColor: Colors.white,
      actions: [
        // NÚT CHỈNH SỬA HIỆN LUÔN KHI CÓ DATA!!!
        FutureBuilder<Map<String, dynamic>?>(
          future: ApiService.getMyThongTinCaNhan(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Padding(
                padding: EdgeInsets.all(16),
                child: SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)),
              );
            }

            final hasData = snapshot.hasData && snapshot.data != null && snapshot.data!.isNotEmpty;

            return TextButton.icon(
              onPressed: _isLoading
                  ? null
                  : () {
                      if (_isEditing) {
                        _updateProfile();
                      } else {
                        if (hasData) {
                          _fillForm(snapshot.data!);
                        }
                        setState(() => _isEditing = true);
                      }
                    },
              icon: _isLoading
                  ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                  : Icon(_isEditing ? Icons.save : Icons.edit),
              label: Text(_isEditing ? "Lưu" : "Chỉnh sửa"),
              style: TextButton.styleFrom(foregroundColor: Colors.white),
            );
          },
        ),
      ],
    ),
      body: FutureBuilder<Map<String, dynamic>?>(
        future: ApiService.getMyThongTinCaNhan(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text("Lỗi: ${snapshot.error}"));
          }

          _data = snapshot.data;

          if (_data == null || _data!.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.person_off, size: 80, color: Colors.grey),
                  const SizedBox(height: 16),
                  const Text("Chưa có thông tin cá nhân", style: TextStyle(fontSize: 18)),
                  ElevatedButton.icon(
                    onPressed: () => setState(() => _isEditing = true),
                    icon: const Icon(Icons.add),
                    label: const Text("Thêm thông tin"),
                  ),
                ],
              ),
            );
          }

          // Nếu đang chỉnh sửa → hiện form, nếu không → hiện card như cũ
          if (_isEditing) {
            return _buildEditForm();
          } else {
            return _buildViewMode();
          }
        },
      ),
    );
  }

  Widget _buildViewMode() {
    final data = _data!;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Card(
        elevation: 8,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildInfoRow(Icons.person, "Họ và tên", data["hoVaTen"] ?? "Chưa cập nhật"),
              _buildInfoRow(Icons.transgender, "Giới tính", data["gioiTinh"] ?? "Chưa cập nhật"),
              _buildInfoRow(Icons.cake, "Ngày sinh", data["ngaySinh"] != null ? _formatDate(data["ngaySinh"]) : "Chưa cập nhật"),
              _buildInfoRow(Icons.phone, "Số điện thoại", _getValue(data, ["sdt", "sDT"]) ?? "Chưa cập nhật"),
              _buildInfoRow(Icons.email, "Email", _getValue(data, ["email", "mail"]) ?? "Chưa cập nhật"),
              _buildInfoRow(Icons.credit_card, "CCCD/CMND", _getValue(data, ["cccd", "cCCD"]) ?? "Chưa cập nhật"),
              _buildInfoRow(Icons.location_on, "Nơi sinh", _getValue(data, ["noiSinh"]) ?? "Chưa cập nhật"),
              _buildInfoRow(Icons.home, "Địa chỉ", [
                data["diaChi"], data["huyen"], data["tinh"]
              ].where((e) => e != null && e.toString().trim().isNotEmpty).join(", ") ?? "Chưa cập nhật"),
              _buildInfoRow(Icons.public, "Quốc gia", _getValue(data, ["quocGia", "quocgia"]) ?? "Việt Nam"),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEditForm() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(controller: _hoVaTenCtrl, decoration: const InputDecoration(labelText: "Họ và tên", prefixIcon: Icon(Icons.person))),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            value: _gioiTinh,
            items: ["Nam", "Nữ", "Khác"].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
            onChanged: (val) => setState(() => _gioiTinh = val),
            decoration: const InputDecoration(labelText: "Giới tính", prefixIcon: Icon(Icons.transgender)),
          ),
          const SizedBox(height: 12),
          InkWell(
            onTap: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: _ngaySinh ?? DateTime(1995),
                firstDate: DateTime(1900),
                lastDate: DateTime.now(),
              );
              if (picked != null) setState(() => _ngaySinh = picked);
            },
            child: InputDecorator(
              decoration: const InputDecoration(labelText: "Ngày sinh", prefixIcon: Icon(Icons.cake)),
              child: Text(_ngaySinh == null ? "Chọn ngày sinh" : DateFormat('dd/MM/yyyy').format(_ngaySinh!)),
            ),
          ),
          const SizedBox(height: 12),
          TextField(controller: _sdtCtrl, keyboardType: TextInputType.phone, decoration: const InputDecoration(labelText: "Số điện thoại", prefixIcon: Icon(Icons.phone))),
          TextField(controller: _emailCtrl, keyboardType: TextInputType.emailAddress, decoration: const InputDecoration(labelText: "Email", prefixIcon: Icon(Icons.email))),
          TextField(controller: _cccdCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: "CCCD/CMND", prefixIcon: Icon(Icons.credit_card))),
          TextField(controller: _noiSinhCtrl, decoration: const InputDecoration(labelText: "Nơi sinh", prefixIcon: Icon(Icons.location_on))),
          TextField(controller: _diaChiCtrl, decoration: const InputDecoration(labelText: "Địa chỉ thường trú", prefixIcon: Icon(Icons.home))),
          TextField(controller: _huyenCtrl, decoration: const InputDecoration(labelText: "Huyện/Quận", prefixIcon: Icon(Icons.location_city))),
          TextField(controller: _tinhCtrl, decoration: const InputDecoration(labelText: "Tỉnh/Thành phố", prefixIcon: Icon(Icons.map))),
          TextField(controller: _quocGiaCtrl, decoration: const InputDecoration(labelText: "Quốc gia", prefixIcon: Icon(Icons.public))),
          const SizedBox(height: 30),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: _isLoading ? null : _updateProfile,
              child: _isLoading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text("Lưu thay đổi", style: TextStyle(fontSize: 18)),
            ),
          ),
          TextButton(
            onPressed: () => setState(() => _isEditing = false),
            child: const Text("Hủy"),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Icon(icon, color: Colors.blue, size: 28),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(color: Colors.grey)),
                const SizedBox(height: 4),
                Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(String iso) {
    try {
      final d = DateTime.parse(iso);
      return DateFormat('dd/MM/yyyy').format(d);
    } catch (e) {
      return iso.split('T')[0].split('-').reversed.join('/');
    }
  }
}