import 'package:flutter/material.dart';
import '../utils/validators.dart';
import '../widgets/custom_widgets.dart';

class AppointmentFormPage extends StatefulWidget {
  const AppointmentFormPage({super.key});

  @override
  State<AppointmentFormPage> createState() => _AppointmentFormPageState();
}

class _AppointmentFormPageState extends State<AppointmentFormPage> {
  final _formKey = GlobalKey<FormState>();

  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  String _selectedService = 'Kiểm tra tổng quát';

  final List<String> _services = [
    'Kiểm tra tổng quát',
    'Dịch vụ 2',
    'Dịch vụ 3',
  ];

  // Lỗi date/time (validate thủ công vì không dùng TextFormField)
  String? _dateError;
  String? _timeError;

  // ---- Mở Date Picker ----
  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),   // không cho chọn ngày quá khứ
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
        _dateError = Validators.validateDate(picked);
      });
    }
  }

  // ---- Mở Time Picker ----
  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() {
        _selectedTime = picked;
        _timeError = Validators.validateTime(picked);
      });
    }
  }

  void _onSubmit() {
    // Validate date/time thủ công
    setState(() {
      _dateError = Validators.validateDate(_selectedDate);
      _timeError = Validators.validateTime(_selectedTime);
    });

    if (_formKey.currentState!.validate() &&
        _dateError == null &&
        _timeError == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(
          'Đặt lịch thành công!\n'
              'Ngày: ${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year} | '
              'Giờ: ${_selectedTime!.format(context)} | '
              'Dịch vụ: $_selectedService',
        )),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('   ĐẶT LỊCH HẸN\nMSSV:6451071029'),
        centerTitle: true,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // ---- Chọn ngày ----
              const Text('Chọn ngày'),
              const SizedBox(height: 4),
              GestureDetector(
                onTap: _pickDate,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: _dateError != null ? Colors.red : Colors.grey,
                      width: _dateError != null ? 2 : 1,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _selectedDate == null
                            ? 'Select Date'
                            : '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}',
                        style: TextStyle(
                          color: _selectedDate == null ? Colors.grey : Colors.black,
                        ),
                      ),
                      const Icon(Icons.calendar_today, color: Colors.grey),
                    ],
                  ),
                ),
              ),
              if (_dateError != null)
                Padding(
                  padding: const EdgeInsets.only(top: 4, left: 4),
                  child: Text(
                    _dateError!,
                    style: const TextStyle(color: Colors.red, fontSize: 12),
                  ),
                ),
              const SizedBox(height: 16),

              // ---- Chọn giờ ----
              const Text('Chọn giờ'),
              const SizedBox(height: 4),
              GestureDetector(
                onTap: _pickTime,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: _timeError != null ? Colors.red : Colors.grey,
                      width: _timeError != null ? 2 : 1,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _selectedTime == null
                            ? 'Chọn giờ'
                            : _selectedTime!.format(context),
                        style: TextStyle(
                          color: _selectedTime == null ? Colors.grey : Colors.black,
                        ),
                      ),
                      const Icon(Icons.access_time, color: Colors.grey),
                    ],
                  ),
                ),
              ),
              if (_timeError != null)
                Padding(
                  padding: const EdgeInsets.only(top: 4, left: 4),
                  child: Text(
                    _timeError!,
                    style: const TextStyle(color: Colors.red, fontSize: 12),
                  ),
                ),
              const SizedBox(height: 16),

              // ---- Dropdown dịch vụ ----
              const Text('Chọn dịch vụ'),
              const SizedBox(height: 4),
              CustomFormField(
                label: '',
                dropdownValue: _selectedService,
                dropdownItems: _services,
                onChanged: (value) => setState(() => _selectedService = value!),
              ),
              const SizedBox(height: 24),

              // ---- Nút Xác nhận ----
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
                    'Xác nhận Đặt lịch',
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