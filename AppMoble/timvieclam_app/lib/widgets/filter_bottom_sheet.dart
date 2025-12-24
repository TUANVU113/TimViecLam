// lib/widgets/filter_bottom_sheet.dart
import 'package:flutter/material.dart';
import '../services/api_service.dart';

class FilterBottomSheet extends StatefulWidget {
  final String initialKeyword;
  final int? loaiHinhId;
  final int? chucDanhId;
  final int? kinhNghiemId;
  final int? bangCapId;
  final int? linhVucId;
  final int? viTriId;
  final Function(Map<String, dynamic>) onApply;
  final VoidCallback onCancel;

  const FilterBottomSheet({
    super.key,
    this.initialKeyword = "",
    this.loaiHinhId,
    this.chucDanhId,
    this.kinhNghiemId,
    this.bangCapId,
    this.linhVucId,
    this.viTriId,
    required this.onApply,
    required this.onCancel,
  });

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  late TextEditingController _keywordCtrl;

  int? _loaiHinhId;
  int? _chucDanhId;
  int? _kinhNghiemId;
  int? _bangCapId;
  int? _linhVucId;
  int? _viTriId;

  bool _loading = true;

  List<Map<String, dynamic>> _loaiHinhList = [];
  List<Map<String, dynamic>> _chucDanhList = [];
  List<Map<String, dynamic>> _kinhNghiemList = [];
  List<Map<String, dynamic>> _bangCapList = [];
  List<Map<String, dynamic>> _linhVucList = [];
  List<Map<String, dynamic>> _viTriList = [];

  @override
  void initState() {
    super.initState();
    _keywordCtrl = TextEditingController(text: widget.initialKeyword);
    _loaiHinhId = widget.loaiHinhId;
    _chucDanhId = widget.chucDanhId;
    _kinhNghiemId = widget.kinhNghiemId;
    _bangCapId = widget.bangCapId;
    _linhVucId = widget.linhVucId;
    _viTriId = widget.viTriId;
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      final results = await Future.wait([
        ApiService.getLoaiHinhLamViecList(),
        ApiService.getChucDanhList(),
        ApiService.getKinhNghiemList(),
        ApiService.getBangCapList(),        // THÊM
        ApiService.getLinhVucList(),         // THÊM
        ApiService.getViTriLamViecList(),    // THÊM (hoặc tên API bạn đang dùng)
      ]);

      if (!mounted) return;

      setState(() {
        _loaiHinhList = _extractData(results[0]);
        _chucDanhList = _extractData(results[1]);
        _kinhNghiemList = _extractData(results[2]);
        _bangCapList = _extractData(results[3]);
        _linhVucList = _extractData(results[4]);
        _viTriList = _extractData(results[5]);
        _loading = false;
      });
    } catch (e) {
      debugPrint("Lỗi tải bộ lọc: $e");
      if (mounted) {
        setState(() => _loading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Không tải được dữ liệu bộ lọc")),
        );
      }
    }
  }

  List<Map<String, dynamic>> _extractData(dynamic response) {
    if (response is Map<String, dynamic> && response.containsKey('data')) {
      final data = response['data'];
      if (data is List) return data.cast<Map<String, dynamic>>();
    }
    if (response is List) return response.cast<Map<String, dynamic>>();
    return [];
  }

  @override
  void dispose() {
    _keywordCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
        top: 20, left: 20, right: 20,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Thanh kéo
            Container(width: 50, height: 5, decoration: BoxDecoration(color: Colors.grey[400], borderRadius: BorderRadius.circular(10))),
            const SizedBox(height: 16),
            const Text("Bộ lọc tìm kiếm", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),

            // Từ khóa
            TextField(
              controller: _keywordCtrl,
              decoration: InputDecoration(
                labelText: "Từ khóa (tên việc, công ty...)",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                filled: true,
                fillColor: Colors.grey[50],
              ),
            ),
            const SizedBox(height: 20),

            // Loading hoặc 6 dropdown
            if (_loading)
              const Padding(padding: EdgeInsets.all(32), child: CircularProgressIndicator(color: Colors.blue))
            else ...[
              _buildDropdown("Loại hình làm việc", _loaiHinhList, _loaiHinhId, ['lhId', 'lhid', 'id'], ['lhName', 'lhname', 'name'], (v) => setState(() => _loaiHinhId = v)),
              const SizedBox(height: 16),
              _buildDropdown("Chức danh", _chucDanhList, _chucDanhId, ['cdId', 'cdid', 'id'], ['cdName', 'cdname', 'name'], (v) => setState(() => _chucDanhId = v)),
              const SizedBox(height: 16),
              _buildDropdown("Kinh nghiệm", _kinhNghiemList, _kinhNghiemId, ['knId', 'knid', 'id'], ['knName', 'knname', 'name'], (v) => setState(() => _kinhNghiemId = v)),
              const SizedBox(height: 16),
              
              _buildDropdown("Lĩnh vực", _linhVucList, _linhVucId, ['lvid', 'linhVucId', 'id'], ['lvName', 'linhVucName', 'name'], (v) => setState(() => _linhVucId = v)),
              const SizedBox(height: 16),
              _buildDropdown("Vị trí", _viTriList, _viTriId, ['vtid', 'viTriId', 'id'], ['vtName', 'viTriName', 'name'], (v) => setState(() => _viTriId = v)),
            ],

            const SizedBox(height: 30),

            // Nút Hủy & Áp dụng
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.red,
                      side: const BorderSide(color: Colors.red),
                    ),
                    onPressed: () {
                      widget.onCancel(); // GỌI HÀM XÓA BỘ LỌC
                      Navigator.pop(context);
                    },
                    child: const Text("Hủy"),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                    onPressed: () {
                      widget.onApply({
                        'keyword': _keywordCtrl.text.trim(),
                        'loaiHinh': _loaiHinhId,
                        'chucDanh': _chucDanhId,
                        'kinhNghiem': _kinhNghiemId,
                        'bangCap': _bangCapId,
                        'linhVuc': _linhVucId,
                        'viTri': _viTriId,
                      });
                      Navigator.pop(context);
                    },
                    child: const Text("Áp dụng", style: TextStyle(color: Colors.white)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // HÀM SIÊU AN TOÀN – KHÔNG BAO GIỜ BỊ LỖI ĐỎ DROPDOWN!!!
  Widget _buildDropdown(
    String label,
    List<Map<String, dynamic>> items,
    int? selectedId,
    List<String> idKeys,
    List<String> nameKeys,
    Function(int?) onChanged,
  ) {
    if (items.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Text("Đang tải $label...", style: TextStyle(color: Colors.grey[600], fontStyle: FontStyle.italic)),
      );
    }

    final bool valueExists = selectedId == null || items.any((item) => _getValue(item, idKeys) == selectedId);
    final int? safeValue = valueExists ? selectedId : null;

    return DropdownButtonFormField<int>(
      value: safeValue,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        filled: true,
        fillColor: Colors.grey[50],
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      ),
      hint: Text("Chọn $label", style: TextStyle(color: Colors.grey[600])),
      isExpanded: true,
      dropdownColor: Colors.white,
      items: items.map((item) {
        final int id = _getValue(item, idKeys) ?? 0;
        final String name = _getValue(item, nameKeys) ?? "Không tên";
        return DropdownMenuItem<int>(value: id, child: Text(name));
      }).toList(),
      onChanged: onChanged,
    );
  }

  dynamic _getValue(Map<String, dynamic> map, List<String> keys) {
    for (final key in keys) {
      if (map.containsKey(key) && map[key] != null) return map[key];
    }
    return null;
  }
}