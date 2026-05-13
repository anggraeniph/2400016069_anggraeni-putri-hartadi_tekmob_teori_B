import 'package:flutter/material.dart';
enum TaskCategory { kuliah, harian, pribadi, penting }

extension TaskCategoryExtension on TaskCategory {
  String get label {
    switch (this) {
      case TaskCategory.kuliah:
        return 'Kuliah';
      case TaskCategory.harian:
        return 'Harian';
      case TaskCategory.pribadi:
        return 'Pribadi';
      case TaskCategory.penting:
        return 'Penting';
    }
  }

  Color get color {
    switch (this) {
      case TaskCategory.kuliah:
        return const Color(0xFFEDE9FE);
      case TaskCategory.harian:
        return const Color(0xFFDCFCE7);
      case TaskCategory.pribadi:
        return const Color(0xFFE0F2FE);
      case TaskCategory.penting:
        return const Color(0xFFFEE2E2);
    }
  }

  Color get textColor {
    switch (this) {
      case TaskCategory.kuliah:
        return const Color(0xFF7C3AED);
      case TaskCategory.harian:
        return const Color(0xFF16A34A);
      case TaskCategory.pribadi:
        return const Color(0xFF0284C7);
      case TaskCategory.penting:
        return const Color(0xFFDC2626);
    }
  }

  Color get borderColor {
    switch (this) {
      case TaskCategory.kuliah:
        return const Color(0xFF2563EB);
      case TaskCategory.harian:
        return const Color(0xFF16A34A);
      case TaskCategory.pribadi:
        return const Color(0xFF7C3AED);
      case TaskCategory.penting:
        return const Color(0xFFDC2626);
    }
  }
}

class Task {
  final String id;
  String title;
  String description;
  TaskCategory category;
  DateTime? deadline;
  TimeOfDay? time;
  bool isCompleted;
  bool reminder;
  int progress;
  String? attachmentName;

  Task({
    required this.id,
    required this.title,
    this.description = '',
    required this.category,
    this.deadline,
    this.time,
    this.isCompleted = false,
    this.reminder = true,
    this.progress = 0,
    this.attachmentName,
  });

  Task copyWith({
    String? title,
    String? description,
    TaskCategory? category,
    DateTime? deadline,
    TimeOfDay? time,
    bool? isCompleted,
    bool? reminder,
    int? progress,
  }) {
    return Task(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      deadline: deadline ?? this.deadline,
      time: time ?? this.time,
      isCompleted: isCompleted ?? this.isCompleted,
      reminder: reminder ?? this.reminder,
      progress: progress ?? this.progress,
      attachmentName: attachmentName,
    );
  }
}