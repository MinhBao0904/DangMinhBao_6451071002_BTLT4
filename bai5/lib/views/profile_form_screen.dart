import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import '../models/profile_model.dart';
import '../utils/validators.dart';
import '../widgets/custom_text_field.dart';

class ProfileFormScreen extends StatefulWidget {
  const ProfileFormScreen({super.key});

  @override
  State<ProfileFormScreen> createState() => _ProfileFormScreenState();
}

class _ProfileFormScreenState extends State<ProfileFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final ProfileModel _profile = ProfileModel();

  // Hàm xử lý chọn file
  Future<void> _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc', 'docx'], // Giới hạn loại file CV
    );

    if (result != null) {
      setState(() {
        _profile.cvFileName = result.files.single.name;
      });
    }
  }

  // Hàm xử lý submit form
  void _submitForm() {
    // 1. Kiểm tra validate của TextField
    if (_formKey.currentState!.validate()) {
      
      // 2. Validate bắt buộc upload file
      if (_profile.cvFileName == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Vui lòng upload CV của bạn!'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      // 3. Validate checkbox xác nhận
      if (!_profile.isConfirmed) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Bạn cần xác nhận thông tin trước khi nộp.'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      // Lưu dữ liệu vào model
      _formKey.currentState!.save();

      // Thông báo thành công
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Thành công'),
          content: Text('Đã nộp hồ sơ của:\n${_profile.name}\nEmail: ${_profile.email}\nFile: ${_profile.cvFileName}'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Đóng'),
            )
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nộp Hồ Sơ Ứng Tuyển'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CustomTextField(
                label: 'Họ và Tên',
                icon: Icons.person,
                validator: Validators.validateName,
                onSaved: (value) => _profile.name = value!,
              ),
              CustomTextField(
                label: 'Email',
                icon: Icons.email,
                validator: Validators.validateEmail,
                onSaved: (value) => _profile.email = value!,
              ),
              
              // Khu vực Upload File
              Card(
                elevation: 0,
                color: Colors.grey.shade100,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      const Text('Upload CV (PDF, DOC, DOCX) *', style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 10),
                      ElevatedButton.icon(
                        onPressed: _pickFile,
                        icon: const Icon(Icons.upload_file),
                        label: const Text('Chọn file'),
                      ),
                      if (_profile.cvFileName != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 8.0),
                          child: Text(
                            'Đã chọn: ${_profile.cvFileName}',
                            style: const TextStyle(color: Colors.green),
                          ),
                        )
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Checkbox xác nhận
              CheckboxListTile(
                title: const Text('Tôi xác nhận các thông tin trên là chính xác.'),
                value: _profile.isConfirmed,
                onChanged: (bool? value) {
                  setState(() {
                    _profile.isConfirmed = value ?? false;
                  });
                },
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: EdgeInsets.zero,
              ),
              const SizedBox(height: 24),

              // Nút Submit
              ElevatedButton(
                onPressed: _submitForm,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('NỘP HỒ SƠ', style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}