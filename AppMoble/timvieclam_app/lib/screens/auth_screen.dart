// lib/screens/auth_screen.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';
import 'main_screen.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});
  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _isLogin = true;
  bool _isLoading = false;

  final _mail = TextEditingController();
  final _pass = TextEditingController();
  final _sdt = TextEditingController();
  final _uvName = TextEditingController();
  final _quocGia = TextEditingController();
  DateTime? _ngaySinh;

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    try {
      final api = ApiService();

      if (_isLogin) {
        // ĐĂNG NHẬP
        final resp = await api.login(_mail.text.trim(), _pass.text);
        await StorageService.saveUser(resp);
        if (!mounted) return;

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const MainScreen()),
        );
      } else {
        // ĐĂNG KÝ – DÙNG EMAIL LÀM tkName → DUY NHẤT 100%
        if (_ngaySinh == null) throw Exception("Vui lòng chọn ngày sinh");

        final String tkName = _mail.text.trim(); // ← SIÊU QUAN TRỌNG: DÙNG EMAIL LÀM USERNAME

        await api.register(
          tkName: tkName,                    // ← ĐÃ SỬA: KHÔNG CÒN "UserApp" NỮA!!!
          sdt: _sdt.text.trim(),
          mail: _mail.text.trim(),
          password: _pass.text,
          uvName: _uvName.text.trim(),
          ngaySinh: _ngaySinh!,
          quocGia: _quocGia.text.trim(),
          linhvucID: "1",
        );

        // Reset sạch sẽ trước khi đăng nhập user mới
        await StorageService.logout();
        ApiService.resetAuth();
        debugPrint("ĐÃ RESET DIO + STORAGE SAU ĐĂNG KÝ – USER MỚI SẠCH 100%");

        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Đăng ký thành công! Vui lòng đăng nhập lại"),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 4),
          ),
        );

        setState(() => _isLogin = true);
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString().replaceFirst('Exception: ', '')),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const Icon(Icons.work, size: 90, color: Colors.blue),
                const SizedBox(height: 20),
                Text(
                  _isLogin ? "Đăng nhập TimViecLam" : "Đăng ký tài khoản",
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 40),

                // Email
                TextFormField(
                  controller: _mail,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: "Email",
                    prefixIcon: Icon(Icons.email),
                  ),
                  validator: (v) {
                    if (v == null || v.isEmpty) return "Nhập email";
                    if (!v.contains('@')) return "Email không hợp lệ";
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Password
                TextFormField(
                  controller: _pass,
                  obscureText: true,
                  decoration: const InputDecoration(labelText: "Mật khẩu", prefixIcon: Icon(Icons.lock)),
                  validator: (v) => v!.length < 6 ? "Mật khẩu ít nhất 6 ký tự" : null,
                ),
                const SizedBox(height: 20),

                // PHẦN ĐĂNG KÝ
                if (!_isLogin) ...[
                  TextFormField(
                    controller: _sdt,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(labelText: "Số điện thoại", prefixIcon: Icon(Icons.phone)),
                    validator: (v) => v!.isEmpty ? "Nhập số điện thoại" : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _uvName,
                    decoration: const InputDecoration(labelText: "Họ tên", prefixIcon: Icon(Icons.person_outline)),
                    validator: (v) => v!.isEmpty ? "Nhập họ tên" : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _quocGia,
                    decoration: const InputDecoration(labelText: "Quốc gia", prefixIcon: Icon(Icons.flag)),
                    validator: (v) => v!.isEmpty ? "Nhập quốc gia" : null,
                  ),
                  const SizedBox(height: 16),
                  InkWell(
                    onTap: () async {
                      _ngaySinh = await showDatePicker(
                        context: context,
                        initialDate: DateTime(1995),
                        firstDate: DateTime(1950),
                        lastDate: DateTime.now(),
                      );
                      setState(() {});
                    },
                    child: InputDecorator(
                      decoration: const InputDecoration(labelText: "Ngày sinh", prefixIcon: Icon(Icons.calendar_today)),
                      child: Text(_ngaySinh == null
                          ? "Chọn ngày sinh"
                          : DateFormat('dd/MM/yyyy').format(_ngaySinh!)),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],

                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _submit,
                    child: _isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : Text(_isLogin ? "Đăng nhập" : "Đăng ký"),
                  ),
                ),

                TextButton(
                  onPressed: () => setState(() => _isLogin = !_isLogin),
                  child: Text(_isLogin
                      ? "Chưa có tài khoản? Đăng ký ngay"
                      : "Đã có tài khoản? Đăng nhập"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}