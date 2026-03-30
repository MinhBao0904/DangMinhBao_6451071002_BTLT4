import 'package:flutter/material.dart';
import '../models/person.dart';
import '../utils/validator.dart';

class PersonFormView extends StatefulWidget {
  const PersonFormView({super.key});

  @override
  State<PersonFormView> createState() => _PersonFormViewState();
}

class _PersonFormViewState extends State<PersonFormView> {
  final _formKey = GlobalKey<FormState>();

  // Controller
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();

  // Dropdown giới tính
  String? gender;

  // Radio tình trạng hôn nhân
  String maritalStatus = "Single";

  // Slider thu nhập
  double income = 50;

  // Submit
  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final person = Person(
      name: _nameController.text,
      age: int.parse(_ageController.text),
      gender: gender ?? "",
      maritalStatus: maritalStatus,
      income: income,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Hello ${person.name}, thu nhập: ${person.income}")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Personal Form"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // ===== NAME =====
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: "Tên",
                    border: OutlineInputBorder(),
                  ),
                  validator: Validator.validateNotEmpty,
                ),

                const SizedBox(height: 16),

                // ===== AGE =====
                TextFormField(
                  controller: _ageController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: "Tuổi",
                    border: OutlineInputBorder(),
                  ),
                  validator: Validator.validateAge,
                ),

                const SizedBox(height: 16),

                // ===== DROPDOWN GIỚI TÍNH =====
                DropdownButtonFormField<String>(
                  value: gender,
                  hint: const Text("Chọn giới tính"),
                  items: const [
                    DropdownMenuItem(value: "Male", child: Text("Nam")),
                    DropdownMenuItem(value: "Female", child: Text("Nữ")),
                  ],
                  onChanged: (value) {
                    setState(() {
                      gender = value;
                    });
                  },
                  validator: (value) {
                    if (value == null) {
                      return "Vui lòng chọn giới tính";
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // ===== RADIO HÔN NHÂN =====
                const Text("Tình trạng hôn nhân"),

                RadioListTile(
                  title: const Text("Độc thân"),
                  value: "Single",
                  groupValue: maritalStatus,
                  onChanged: (value) {
                    setState(() {
                      maritalStatus = value!;
                    });
                  },
                ),

                RadioListTile(
                  title: const Text("Đã kết hôn"),
                  value: "Married",
                  groupValue: maritalStatus,
                  onChanged: (value) {
                    setState(() {
                      maritalStatus = value!;
                    });
                  },
                ),

                const SizedBox(height: 16),

                // ===== SLIDER THU NHẬP =====
                Text("Thu nhập: ${income.toStringAsFixed(0)}"),

                Slider(
                  value: income,
                  min: 0,
                  max: 100,
                  divisions: 100,
                  label: income.toStringAsFixed(0),
                  onChanged: (value) {
                    setState(() {
                      income = value;
                    });
                  },
                ),

                const SizedBox(height: 20),

                // ===== BUTTON =====
                Center(
                  child: ElevatedButton(
                    onPressed: _submit,
                    child: const Text("Submit"),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}