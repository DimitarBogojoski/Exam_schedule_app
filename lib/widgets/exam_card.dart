import 'package:flutter/material.dart';

import '../models/exam.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  final VoidCallback onTap;

  const ExamCard({super.key, required this.exam, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isPast = exam.isPast;
    final color = isPast ? Colors.grey : Colors.deepPurple;
    final bg = isPast ? Colors.grey.shade200 : Colors.deepPurple.shade50;

    return Card(
      color: bg,
      elevation: 3,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: color, width: 1.2),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    isPast ? Icons.check_circle : Icons.school,
                    color: color,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      exam.subjectName,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: color,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Icon(Icons.calendar_today, size: 18, color: color),
                  const SizedBox(width: 6),
                  Text(exam.formattedDate),
                  const SizedBox(width: 16),
                  Icon(Icons.access_time, size: 18, color: color),
                  const SizedBox(width: 6),
                  Text(exam.formattedTime),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Icon(Icons.location_on, size: 18, color: color),
                  const SizedBox(width: 6),
                  Expanded(child: Text(exam.roomsText)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
