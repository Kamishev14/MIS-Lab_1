import 'package:flutter/material.dart';
import '../models/exam.dart';
import 'package:intl/intl.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailScreen({super.key, required this.exam});

  String timeRemaining() {
    final now = DateTime.now();
    final diff = exam.dateTime.difference(now);

    if (diff.isNegative) return 'Испитот веќе помина.';

    final days = diff.inDays;
    final hours = diff.inHours % 24;

    return '$days дена, $hours часа преостануваат до испитот';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(exam.subjectName)),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Card(
          elevation: 3,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(exam.subjectName, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(Icons.calendar_month),
                    const SizedBox(width: 8),
                    Text(DateFormat('dd.MM.yyyy – HH:mm').format(exam.dateTime)),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(Icons.location_on),
                    const SizedBox(width: 8),
                    Text('Простории: ${exam.rooms.join(', ')}'),
                  ],
                ),
                const SizedBox(height: 20),
                Text(timeRemaining(), style: const TextStyle(fontSize: 16, color: Colors.blueAccent)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
