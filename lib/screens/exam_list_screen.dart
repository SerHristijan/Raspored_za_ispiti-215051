import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';
import 'exam_detail_screen.dart';

class ExamListScreen extends StatelessWidget {
  final String studentIndex = "215051"; // заменете со вашиот број на индекс

  final List<Exam> exams = [
    Exam(subjectName: "Математика 1", dateTime: DateTime(2025, 1, 12, 9, 0), rooms: ["A1", "A2"]),
    Exam(subjectName: "Програмирање", dateTime: DateTime(2025, 1, 15, 12, 0), rooms: ["B1"]),
    Exam(subjectName: "Физика", dateTime: DateTime(2025, 1, 18, 10, 0), rooms: ["C3"]),
    Exam(subjectName: "Бази на податоци", dateTime: DateTime(2025, 1, 20, 8, 30), rooms: ["D2"]),
    Exam(subjectName: "Интернет технологии", dateTime: DateTime(2025, 1, 22, 13, 0), rooms: ["E1", "E2"]),
    Exam(subjectName: "Архитектура на компјутери", dateTime: DateTime(2024, 12, 10, 9, 0), rooms: ["A3"]),
    Exam(subjectName: "Алгоритми и структури", dateTime: DateTime(2025, 1, 25, 10, 0), rooms: ["C1"]),
    Exam(subjectName: "Оперативни системи", dateTime: DateTime(2025, 1, 28, 11, 0), rooms: ["B3"]),
    Exam(subjectName: "Мрежи", dateTime: DateTime(2025, 2, 2, 9, 0), rooms: ["D1"]),
    Exam(subjectName: "Вештачка интелигенција", dateTime: DateTime(2025, 2, 10, 14, 0), rooms: ["E3"]),
  ];

  ExamListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    exams.sort((a, b) => a.dateTime.compareTo(b.dateTime));
    final now = DateTime.now();

    return Scaffold(
      appBar: AppBar(
        title: Text("Распоред за испити - $studentIndex"),
        centerTitle: true,
        backgroundColor: Colors.indigo,
      ),
      body: ListView.builder(
        itemCount: exams.length,
        itemBuilder: (context, index) {
          final exam = exams[index];
          final isPast = exam.dateTime.isBefore(now);
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ExamDetailScreen(exam: exam),
                ),
              );
            },
            child: ExamCard(exam: exam, isPast: isPast),
          );
        },
      ),
      bottomNavigationBar: Container(
        color: Colors.indigo.shade100,
        padding: const EdgeInsets.all(12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.school, color: Colors.indigo),
            const SizedBox(width: 8),
            Text(
              "Вкупно испити: ${exams.length}",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
