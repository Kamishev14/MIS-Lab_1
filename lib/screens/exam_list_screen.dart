import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../screens/exam_detail_screen.dart';
import '../widgets/exam_card.dart';

class ExamListScreen extends StatelessWidget {
  final List<Exam> exams = [
    Exam(subjectName: 'Дискретна математика', dateTime: DateTime(2025, 11, 9, 9, 0), rooms: ['Лаб 2']),
    Exam(subjectName: 'Структурно програмирање', dateTime: DateTime(2025, 11, 10, 10, 0), rooms: ['Лаб 3']),
    Exam(subjectName: 'Напредно програмирање', dateTime: DateTime(2025, 11, 12, 9, 30), rooms: ['Лаб 112']),
    Exam(subjectName: 'Бази на податоци', dateTime: DateTime(2025, 11, 12, 12, 0), rooms: ['Лаб 113']),
    Exam(subjectName: 'Алгоритми и податочни структури', dateTime: DateTime(2025, 11, 18, 8, 30), rooms: ['Лаб 117']),
    Exam(subjectName: 'Оперативни системи', dateTime: DateTime(2025, 11, 20, 12, 0), rooms: ['Лаб 138']),
    Exam(subjectName: 'Компјутерски мрежи и безбедност', dateTime: DateTime(2025, 11, 24, 10, 0), rooms: ['Лаб 200аб']),
    Exam(subjectName: 'Мобилни информациски системи', dateTime: DateTime(2025, 12, 3, 9, 0), rooms: ['Лаб 200в']),
    Exam(subjectName: 'Веб програмирање', dateTime: DateTime(2025, 12, 15, 9, 0), rooms: ['Лаб 215']),
    Exam(subjectName: 'Информациски системи', dateTime: DateTime(2025, 12, 18, 10, 0), rooms: ['Лаб 117']),
  ];


  ExamListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Подреди по датум
    exams.sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Распоред за испити - 224006'), 
      ),
      body: ListView.builder(
        itemCount: exams.length,
        itemBuilder: (context, index) {
          final exam = exams[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ExamDetailScreen(exam: exam),
                ),
              );
            },
            child: ExamCard(exam: exam),
          );
        },
      ),
      bottomNavigationBar: BottomAppBar(
        color: Colors.blueGrey[50],
        padding: const EdgeInsets.all(12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.school, color: Colors.blue),
            const SizedBox(width: 8),
            Text(
              'Вкупно испити: ${exams.length}',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
