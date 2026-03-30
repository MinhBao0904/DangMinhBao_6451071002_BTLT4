import 'package:flutter/material.dart';
import '../models/user.dart';
import '../utils/validator.dart';
import '../widgets/custom_textfield.dart';

// StatefulWidget vì có thay đổi trạng thái (checkbox + validate)
class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  // key của Form để validate
  final _formKey = GlobalKey<FormState>();

  // controller để lấy dữ liệu
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool isChecked = false; // checkbox
  bool isValid = false;   // kiểm tra form hợp lệ

  // Hàm kiểm tra form + checkbox
  void _checkValid() {
    final valid = _formKey.currentState?.validate() ?? false;

    setState(() {
      isValid = valid && isChecked;
    });
  }

  // Submit
  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final user = User(
      name: _nameController.text,
      email: _emailController.text,
      password: _passwordController.text,
    );

    // Hiển thị SnackBar
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Đăng ký thành công: ${user.name}")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Register Form"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          onChanged: _checkValid, // mỗi lần nhập sẽ check lại
          child: Column(
            children: [
              // Họ tên
              CustomTextField(
                label: "Họ tên",
                controller: _nameController,
                validator: Validator.validateNotEmpty,
              ),

              const SizedBox(height: 16),

              // Email
              CustomTextField(
                label: "Email",
                controller: _emailController,
                validator: Validator.validateEmail,
              ),

              const SizedBox(height: 16),

              // Password
              CustomTextField(
                label: "Mật khẩu",
                obscureText: true,
                controller: _passwordController,
                validator: Validator.validateNotEmpty,
              ),

              const SizedBox(height: 16),

              // Checkbox
              Row(
                children: [
                  Checkbox(
                    value: isChecked,
                    onChanged: (value) {
                      setState(() {
                        isChecked = value!;
                      });
                      _checkValid();
                    },
                  ),
                  const Text("Đồng ý điều khoản"),
                ],
              ),

              const SizedBox(height: 20),

              // Button submit
              ElevatedButton(
                onPressed: isValid ? _submit : null, // disable nếu chưa hợp lệ
                child: const Text("Submit"),
              )
            ],
          ),
        ),
      ),
    );
  }
}