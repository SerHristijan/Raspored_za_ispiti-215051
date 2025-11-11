import 'package:flutter/material.dart';
import '../models/exam.dart';
import 'package:intl/intl.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  final bool isPast;

  const ExamCard({super.key, required this.exam, required this.isPast});

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('dd.MM.yyyy');
    final timeFormat = DateFormat('HH:mm');

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      color: isPast ? Colors.grey.shade200 : Colors.lightBlue.shade50,
      elevation: 3,
      child: ListTile(
        leading: Icon(
          Icons.calendar_month,
          color: isPast ? Colors.grey : Colors.indigo,
        ),
        title: Text(
          exam.subjectName,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isPast ? Colors.grey : Colors.black,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.date_range, size: 16),
                const SizedBox(width: 4),
                Text("${dateFormat.format(exam.dateTime)} - ${timeFormat.format(exam.dateTime)}"),
              ],
            ),
            Row(
              children: [
                const Icon(Icons.room, size: 16),
                const SizedBox(width: 4),
                Text(exam.rooms.join(", ")),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
