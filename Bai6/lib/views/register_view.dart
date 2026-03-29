import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../utils/validators.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/password_field.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  final _nameFocus = FocusNode();
  final _emailFocus = FocusNode();
  final _passwordFocus = FocusNode();
  final _confirmFocus = FocusNode();

  // Realtime errors
  String? _nameError;
  String? _emailError;
  List<String> _passwordErrors = [];
  String? _confirmError;

  // Track if user has started typing each field (to show realtime errors)
  bool _nameTouched = false;
  bool _emailTouched = false;
  bool _passwordTouched = false;
  bool _confirmTouched = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    _nameFocus.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    _confirmFocus.dispose();
    super.dispose();
  }

  void _onNameChanged(String value) {
    if (!_nameTouched) setState(() => _nameTouched = true);
    setState(() => _nameError = Validators.validateFullName(value));
  }

  void _onEmailChanged(String value) {
    if (!_emailTouched) setState(() => _emailTouched = true);
    setState(() => _emailError = Validators.validateEmail(value));
  }

  void _onPasswordChanged(String value) {
    if (!_passwordTouched) setState(() => _passwordTouched = true);
    setState(() {
      _passwordErrors = Validators.validatePasswordRealtime(value);
      // Also re-validate confirm field if already touched
      if (_confirmTouched) {
        _confirmError = Validators.validateConfirmPassword(
            value, _confirmController.text);
      }
    });
  }

  void _onConfirmChanged(String value) {
    if (!_confirmTouched) setState(() => _confirmTouched = true);
    setState(() => _confirmError = Validators.validateConfirmPassword(
        _passwordController.text, value));
  }

  bool get _isFormValid =>
      _nameError == null &&
          _nameTouched &&
          _emailError == null &&
          _emailTouched &&
          _passwordErrors.isEmpty &&
          _passwordTouched &&
          _confirmError == null &&
          _confirmTouched;

  void _submit() {
    // Force validate all fields
    setState(() {
      _nameTouched = true;
      _emailTouched = true;
      _passwordTouched = true;
      _confirmTouched = true;
      _nameError = Validators.validateFullName(_nameController.text);
      _emailError = Validators.validateEmail(_emailController.text);
      _passwordErrors =
          Validators.validatePasswordRealtime(_passwordController.text);
      _confirmError = Validators.validateConfirmPassword(
          _passwordController.text, _confirmController.text);
    });

    if (!_isFormValid) return;

    final user = UserModel(
      fullName: _nameController.text.trim(),
      email: _emailController.text.trim(),
      password: _passwordController.text,
    );

    debugPrint('Registered: $user');

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Đăng ký thành công!'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Họ tên: ${user.fullName}'),
            Text('Email: ${user.email}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text('Form Đăng ký Tài khoản Nâng cao\nMSSV:6451071029'),
        backgroundColor: const Color(0xFF4CAF8E),
        foregroundColor: Colors.white,
        titleTextStyle: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header
            Container(
              width: double.infinity,
              color: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 28),
              child: const Center(
                child: Text(
                  'Đăng ký Tài khoản',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            // Form card
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  // Họ tên
                  CustomTextField(
                    hint: 'Họ tên',
                    controller: _nameController,
                    errorText: _nameTouched ? _nameError : null,
                    onChanged: _onNameChanged,
                    focusNode: _nameFocus,
                    nextFocusNode: _emailFocus,
                  ),
                  const SizedBox(height: 20),

                  // Email
                  CustomTextField(
                    hint: 'Email',
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    errorText: _emailTouched ? _emailError : null,
                    onChanged: _onEmailChanged,
                    focusNode: _emailFocus,
                    nextFocusNode: _passwordFocus,
                  ),
                  const SizedBox(height: 20),

                  // Mật khẩu
                  _buildLabel('Mật khẩu'),
                  PasswordField(
                    hint: 'Mật khẩu',
                    controller: _passwordController,
                    realtimeErrors: _passwordTouched ? _passwordErrors : [],
                    onChanged: _onPasswordChanged,
                    focusNode: _passwordFocus,
                    nextFocusNode: _confirmFocus,
                  ),
                  const SizedBox(height: 20),

                  // Xác nhận mật khẩu
                  _buildLabel('Xác nhận mật khẩu'),
                  PasswordField(
                    hint: 'Xác nhận mật khẩu',
                    controller: _confirmController,
                    submitError: _confirmTouched ? _confirmError : null,
                    onChanged: _onConfirmChanged,
                    focusNode: _confirmFocus,
                  ),
                  const SizedBox(height: 32),

                  // Đăng ký button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _submit,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF4CAF8E),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Text(
                        'Đăng ký',
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 12,
          color: Colors.red,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}