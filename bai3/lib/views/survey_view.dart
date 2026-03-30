import 'package:flutter/material.dart';
import '../models/survey.dart';
import '../widgets/hobby_checkbox.dart';
import '../widgets/satisfaction_radio.dart';

class SurveyView extends StatefulWidget {
  const SurveyView({super.key});

  @override
  State<SurveyView> createState() => _SurveyViewState();
}

class _SurveyViewState extends State<SurveyView> {

  final List<String> hobbyOptions = [
    "Đọc sách",
    "Nghe nhạc",
    "Chơi game",
    "Du lịch",
  ];

  List<String> selectedHobbies = [];

  String satisfaction = "Good";

  final TextEditingController noteController = TextEditingController();

  String? errorText;

  void _submit() {
    if (selectedHobbies.isEmpty) {
      setState(() {
        errorText = "Vui lòng chọn ít nhất 1 sở thích";
      });
      return;
    }

    setState(() {
      errorText = null;
    });

    final survey = Survey(
      hobbies: selectedHobbies,
      satisfaction: satisfaction,
      note: noteController.text,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Sở thích: ${survey.hobbies.join(", ")}"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Survey Form"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            // ===== CHECKBOX =====
            const Text("Chọn sở thích:"),

            ...hobbyOptions.map((hobby) {
              return HobbyCheckbox(
                hobby: hobby,
                isSelected: selectedHobbies.contains(hobby),
                onChanged: (value) {
                  setState(() {
                    if (value!) {
                      selectedHobbies.add(hobby);
                    } else {
                      selectedHobbies.remove(hobby);
                    }
                  });
                },
              );
            }),

            if (errorText != null)
              Text(errorText!, style: const TextStyle(color: Colors.red)),

            const SizedBox(height: 16),

            // ===== RADIO =====
            const Text("Mức độ hài lòng:"),

            SatisfactionRadio(
              title: "Tốt",
              value: "Good",
              groupValue: satisfaction,
              onChanged: (value) {
                setState(() {
                  satisfaction = value!;
                });
              },
            ),

            SatisfactionRadio(
              title: "Bình thường",
              value: "Normal",
              groupValue: satisfaction,
              onChanged: (value) {
                setState(() {
                  satisfaction = value!;
                });
              },
            ),

            SatisfactionRadio(
              title: "Kém",
              value: "Bad",
              groupValue: satisfaction,
              onChanged: (value) {
                setState(() {
                  satisfaction = value!;
                });
              },
            ),

            const SizedBox(height: 16),

            // ===== TEXT =====
            TextField(
              controller: noteController,
              decoration: const InputDecoration(
                labelText: "Ghi chú",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: _submit,
              child: const Text("Submit"),
            )
          ],
        ),
      ),
    );
  }
}