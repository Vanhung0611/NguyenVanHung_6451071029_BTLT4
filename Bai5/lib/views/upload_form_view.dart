import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

import '../models/profile_model.dart';
import '../utils/validators.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/cv_file_picker.dart';
import '../widgets/confirm_checkbox.dart';

class UploadFormView extends StatefulWidget {
  const UploadFormView({super.key});

  @override
  State<UploadFormView> createState() => _UploadFormViewState();
}

class _UploadFormViewState extends State<UploadFormView> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();

  String? _cvFilePath;
  String? _cvFileName;
  String? _cvError;
  bool _isConfirmed = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _pickCvFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'docx'],
    );

    if (result != null && result.files.isNotEmpty) {
      setState(() {
        _cvFilePath = result.files.single.path;
        _cvFileName = result.files.single.name;
        _cvError = null; // Clear error when file is selected
      });
    }
  }

  void _submitForm() {
    // Validate CV separately
    setState(() {
      _cvError = Validators.validateCvFile(_cvFilePath);
    });

    final isFormValid = _formKey.currentState!.validate();
    final isCvValid = _cvError == null;

    if (!isFormValid || !isCvValid) return;

    if (!_isConfirmed) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Vui lòng xác nhận thông tin trước khi nộp!'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    final profile = ProfileModel(
      fullName: _nameController.text.trim(),
      email: _emailController.text.trim(),
      cvFilePath: _cvFilePath,
      cvFileName: _cvFileName,
      isConfirmed: _isConfirmed,
    );

    debugPrint('Submitted: $profile');

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Nộp hồ sơ thành công!'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Họ tên: ${profile.fullName}'),
            Text('Email: ${profile.email}'),
            Text('CV: ${profile.cvFileName}'),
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
      appBar: AppBar(
        leading: const Icon(Icons.menu),
        title: const Text(
          'Bài 5: Form upload hồ sơ\nMSSV:6451071029',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        backgroundColor: Colors.blueGrey,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Full Name
              CustomTextField(
                label: 'Họ và tên',
                hint: 'Full Name',
                controller: _nameController,
                validator: Validators.validateFullName,
              ),
              const SizedBox(height: 16),

              // Email
              CustomTextField(
                label: 'Email',
                hint: 'Hint Email',
                controller: _emailController,
                validator: Validators.validateEmail,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16),

              // CV File Picker
              CvFilePicker(
                fileName: _cvFileName,
                errorText: _cvError,
                onPick: _pickCvFile,
              ),
              const SizedBox(height: 16),

              // Confirm Checkbox
              ConfirmCheckbox(
                value: _isConfirmed,
                onChanged: (val) => setState(() => _isConfirmed = val ?? false),
              ),
              const SizedBox(height: 24),

              // Submit Button
              ElevatedButton(
                onPressed: _submitForm,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'Nộp Hồ Sơ',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}