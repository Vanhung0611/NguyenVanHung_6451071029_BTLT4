import 'package:flutter/material.dart';
import '../utils/validators.dart';
import '../widgets/custom_text_form_field.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _emailController    = TextEditingController();
  final _passwordController = TextEditingController();

  bool _agreeToTerms = false;
  bool _obscurePass  = true;

  void _onSubmit() {
    if (_formKey.currentState!.validate() && _agreeToTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Đăng ký thành công!')),
      );
    } else if (!_agreeToTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vui lòng đồng ý điều khoản!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Đăng Ký Tài Khoản'),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
        // Link "Đã có tài khoản?" ở góc phải
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text(
              'Đã có tài khoản?\nĐăng nhập',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // ---- Avatar icon ----
              const CircleAvatar(
                radius: 40,
                backgroundColor: Colors.grey,
                child: Icon(Icons.account_circle, size: 70, color: Colors.white),
              ),
              const SizedBox(height: 8),
              const Text('MSSV:6451071029', style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 24),

              // ---- Họ và tên ----
              CustomTextFormField(
                label: 'Họ và tên',
                hint: 'Nguyen Van A',
                controller: _fullNameController,
                validator: Validators.validateFullName,
              ),
              const SizedBox(height: 16),

              // ---- Email ----
              CustomTextFormField(
                label: 'Email',
                hint: 'example@domain.com',
                controller: _emailController,
                validator: Validators.validateEmail,
              ),
              const SizedBox(height: 16),

              // ---- Mật khẩu ----
              CustomTextFormField(
                label: 'Mật khẩu',
                hint: '••••••••',
                controller: _passwordController,
                validator: Validators.validatePassword,
                obscureText: _obscurePass,
                suffixIcon: IconButton(
                  icon: Icon(_obscurePass ? Icons.visibility_off : Icons.visibility),
                  onPressed: () => setState(() => _obscurePass = !_obscurePass),
                ),
              ),
              const SizedBox(height: 12),

              // ---- Checkbox điều khoản ----
              Row(
                children: [
                  Checkbox(
                    value: _agreeToTerms,
                    activeColor: Colors.blue,
                    onChanged: (value) => setState(() => _agreeToTerms = value!),
                  ),
                  const Expanded(
                    child: Text('Tôi đồng ý với các Điều khoản & Chính sách'),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // ---- Nút Đăng Ký (màu cam) ----
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _onSubmit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Đăng Ký',
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}