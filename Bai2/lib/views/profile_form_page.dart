import 'package:flutter/material.dart';
import '../utils/validators.dart';
import '../widgets/custom_widgets.dart';

class ProfileFormPage extends StatefulWidget {
  const ProfileFormPage({super.key});

  @override
  State<ProfileFormPage> createState() => _ProfileFormPageState();
}

class _ProfileFormPageState extends State<ProfileFormPage> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _ageController  = TextEditingController();

  String _gender        = 'Nam';
  String _maritalStatus = 'Độc thân';
  double _income        = 15;

  final List<String> _genderOptions  = ['Nam', 'Nữ', 'Khác'];
  final List<String> _maritalOptions = ['Độc thân', 'Kết hôn', 'Ly hôn'];

  void _onSubmit() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(
          'Tên: ${_nameController.text} | '
              'Tuổi: ${_ageController.text} | '
              'Giới tính: $_gender | '
              'Hôn nhân: $_maritalStatus | '
              'Thu nhập: ${_income.toInt()} tr VND',
        )),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('FORM THÔNG TIN CÁ NHÂN\n        MSSV:6451071029'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // ---- Họ và tên ----
              CustomFormField(
                label: 'Họ và tên',
                hint: 'Nhập tên của bạn',
                controller: _nameController,
                validator: Validators.validateName,
              ),
              const SizedBox(height: 16),

              // ---- Tuổi ----
              CustomFormField(
                label: 'Tuổi',
                hint: 'Nhập tuổi của bạn',
                controller: _ageController,
                validator: Validators.validateAge,
              ),
              const SizedBox(height: 16),

              // ---- Dropdown giới tính ----
              CustomFormField(
                label: 'Giới tính',
                dropdownValue: _gender,
                dropdownItems: _genderOptions,
                onChanged: (value) => setState(() => _gender = value!),
              ),
              const SizedBox(height: 16),

              // ---- Radio tình trạng hôn nhân ----
              const Text('Tình trạng hôn nhân'),
              ..._maritalOptions.map((status) => RadioListTile<String>(
                title: Text(status),
                value: status,
                groupValue: _maritalStatus,
                onChanged: (value) => setState(() => _maritalStatus = value!),
                contentPadding: EdgeInsets.zero,
              )),
              const SizedBox(height: 8),

              // ---- Slider mức thu nhập ----
              const Text('Mức thu nhập'),
              Center(
                child: Text(
                  'Mức: ${_income.toInt()} tr VND',
                  style: const TextStyle(fontWeight: FontWeight.bold,fontSize: 20),
                ),
              ),
              Slider(
                value: _income,
                min: 0,
                max: 30,
                divisions: 30,
                label: '${_income.toInt()} tr VND',
                onChanged: (value) => setState(() => _income = value),
              ),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('0\ntr VND',  textAlign: TextAlign.center),
                  Text('10\ntr VND', textAlign: TextAlign.center),
                  Text('20\ntr VND', textAlign: TextAlign.center),
                  Text('30\ntr VND', textAlign: TextAlign.center),
                ],
              ),
              const SizedBox(height: 24),

              // ---- Nút Lưu ----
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
                    'Lưu thông tin',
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