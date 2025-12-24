// lib/screens/upload_cv_screen.dart
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';

class UploadCVScreen extends StatefulWidget {
  const UploadCVScreen({super.key});
  @override
  State<UploadCVScreen> createState() => _UploadCVScreenState();
}

class _UploadCVScreenState extends State<UploadCVScreen> {
  final _formKey = GlobalKey<FormState>();
  final _hsNameController = TextEditingController();
  PlatformFile? _selectedFile;
  String? _cvPath;
  bool _isLoading = false;

  Future<void> _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc', 'docx'],
    );
    if (result != null) {
      setState(() => _selectedFile = result.files.first);
    }
  }

  Future<void> _uploadCV() async {
    if (!_formKey.currentState!.validate() || _selectedFile == null) return;

    setState(() => _isLoading = true);
    try {
      final result = await ApiService.uploadCV(
        hsName: _hsNameController.text,
        file: _selectedFile!,
      );
      setState(() => _cvPath = result['viTriFile']);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Upload CV thành công!"), backgroundColor: Colors.green),
      );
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
      appBar: AppBar(title: const Text("Upload CV"), backgroundColor: Colors.blue, foregroundColor: Colors.white),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _hsNameController,
                decoration: const InputDecoration(labelText: "Tên hồ sơ (ví dụ: CV IT 2025)", prefixIcon: Icon(Icons.title)),
                validator: (v) => v!.isEmpty ? "Nhập tên hồ sơ" : null,
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: _pickFile,
                icon: const Icon(Icons.attach_file),
                label: Text(_selectedFile?.name ?? "Chọn file CV (.pdf, .doc, .docx)"),
              ),
              const SizedBox(height: 20),
              _isLoading
                  ? const CircularProgressIndicator()
                  : SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: _uploadCV,
                        child: const Text("Upload CV", style: TextStyle(fontSize: 18)),
                      ),
                    ),
              const SizedBox(height: 30),
              if (_cvPath != null)
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.picture_as_pdf, color: Colors.red),
                    title: const Text("CV đã upload"),
                    subtitle: Text(_cvPath!.split('\\').last),
                    trailing: const Icon(Icons.remove_red_eye),
                    onTap: () {
                      // Mở file (trên máy ảo có thể không xem được, nhưng server đã lưu)
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("CV đã lưu trên server!")),
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}