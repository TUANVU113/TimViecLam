// lib/screens/apply_job_screen.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/cv_response.dart'; // ← CHÍNH LÀ FILE BẠN VỪA GỬI – DÙNG CÁI NÀY!!!
import '../services/api_service.dart';

class ApplyJobScreen extends StatefulWidget {
  final int tinTuyenDungId;
  final String tieuDeTin;
  final String tenCongTy;

  const ApplyJobScreen({
    super.key,
    required this.tinTuyenDungId,
    required this.tieuDeTin,
    required this.tenCongTy,
  });

  @override
  State<ApplyJobScreen> createState() => _ApplyJobScreenState();
}

class _ApplyJobScreenState extends State<ApplyJobScreen> {
  bool _isLoading = false;

  List<HoSoItem> _hoSoList = [];
  HoSoItem? _selectedHoSo;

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
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    try {
      // DÙNG CHÍNH XÁC MODEL TRONG cv_response.dart – KHÔNG LỖI, KHÔNG TRÙNG!!!
      final List<HoSoItem> hoSoList = await ApiService.getListHoSo();

      final thongTin = await ApiService.getMyThongTinCaNhan();

      setState(() {
        _hoSoList = hoSoList;
        if (_hoSoList.isNotEmpty) {
          _selectedHoSo = _hoSoList.first;
        }

        if (thongTin != null) {
          _hoVaTenCtrl.text = thongTin["hoVaTen"] ?? "";
          _sdtCtrl.text = thongTin["sdt"] ?? thongTin["SDT"] ?? "";
          _emailCtrl.text = thongTin["email"] ?? thongTin["mail"] ?? "";
          _cccdCtrl.text = thongTin["cccd"] ?? "";
          _noiSinhCtrl.text = thongTin["noiSinh"] ?? "";
          _diaChiCtrl.text = thongTin["diaChi"] ?? "";
          _huyenCtrl.text = thongTin["huyen"] ?? "";
          _tinhCtrl.text = thongTin["tinh"] ?? "";
          _quocGiaCtrl.text = thongTin["quocGia"] ?? "Việt Nam";
          _gioiTinh = thongTin["gioiTinh"] ?? "Nam";
          if (thongTin["ngaySinh"] != null) {
            _ngaySinh = DateTime.tryParse(thongTin["ngaySinh"].toString());
          }
        }
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Lỗi tải dữ liệu: $e"), backgroundColor: Colors.red),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _nopDon() async {
    if (_selectedHoSo == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Vui lòng chọn hồ sơ ứng tuyển!")),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      await ApiService.nopDonUngTuyen(
        tinTuyenDungId: widget.tinTuyenDungId,
        hoSoId: _selectedHoSo!.hsid,
        hoVaTen: _hoVaTenCtrl.text.trim().isEmpty ? null : _hoVaTenCtrl.text.trim(),
        gioiTinh: _gioiTinh,
        ngaySinh: _ngaySinh,
        sdt: _sdtCtrl.text.trim().isEmpty ? null : _sdtCtrl.text.trim(),
        email: _emailCtrl.text.trim().isEmpty ? null : _emailCtrl.text.trim(),
        quocGia: _quocGiaCtrl.text.trim().isEmpty ? null : _quocGiaCtrl.text.trim(),
        tinh: _tinhCtrl.text.trim().isEmpty ? null : _tinhCtrl.text.trim(),
        huyen: _huyenCtrl.text.trim().isEmpty ? null : _huyenCtrl.text.trim(),
        diaChi: _diaChiCtrl.text.trim().isEmpty ? null : _diaChiCtrl.text.trim(),
        cccd: _cccdCtrl.text.trim().isEmpty ? null : _cccdCtrl.text.trim(),
        noiSinh: _noiSinhCtrl.text.trim().isEmpty ? null : _noiSinhCtrl.text.trim(),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Ứng tuyển thành công! Chúc bạn sớm nhận phản hồi"),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 5),
        ),
      );
      Navigator.pop(context, true);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Lỗi: $e"), backgroundColor: Colors.red),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Nộp đơn ứng tuyển"),
        backgroundColor: Colors.orange.shade700,
        foregroundColor: Colors.white,
      ),
      body: _isLoading && _hoSoList.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Card(
                    color: Colors.orange.shade50,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(widget.tieuDeTin, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 8),
                          Text("Công ty: ${widget.tenCongTy}"),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  const Text("Chọn hồ sơ ứng tuyển", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<HoSoItem>(
                    value: _selectedHoSo,
                    decoration: InputDecoration(
                      labelText: "Chọn CV",
                      prefixIcon: const Icon(Icons.description),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    items: _hoSoList.map((cv) {
                      return DropdownMenuItem(
                        value: cv,
                        child: Text(cv.hsName),
                      );
                    }).toList(),
                    onChanged: (value) => setState(() => _selectedHoSo = value),
                  ),
                  const SizedBox(height: 32),

                  // Form cập nhật thông tin
                  const Text("Cập nhật thông tin cá nhân (không bắt buộc)", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const Divider(thickness: 1.5),
                  const SizedBox(height: 16),

                  // Các field như cũ...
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
                  TextField(controller: _cccdCtrl, decoration: const InputDecoration(labelText: "CCCD/CMND", prefixIcon: Icon(Icons.credit_card))),
                  TextField(controller: _noiSinhCtrl, decoration: const InputDecoration(labelText: "Nơi sinh", prefixIcon: Icon(Icons.location_on))),
                  TextField(controller: _diaChiCtrl, decoration: const InputDecoration(labelText: "Địa chỉ thường trú", prefixIcon: Icon(Icons.home))),
                  TextField(controller: _huyenCtrl, decoration: const InputDecoration(labelText: "Huyện/Quận", prefixIcon: Icon(Icons.location_city))),
                  TextField(controller: _tinhCtrl, decoration: const InputDecoration(labelText: "Tỉnh/Thành phố", prefixIcon: Icon(Icons.map))),
                  TextField(controller: _quocGiaCtrl, decoration: const InputDecoration(labelText: "Quốc gia", prefixIcon: Icon(Icons.public))),

                  const SizedBox(height: 40),
                  SizedBox(
                    width: double.infinity,
                    height: 60,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _nopDon,
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.orange.shade700),
                      child: _isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text("NỘP ĐƠN NGAY", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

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
}