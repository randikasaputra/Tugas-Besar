class Lesson {
  final String id;
  final String title;
  final String description;
  final String videoUrl;
  final bool isCompleted;

  Lesson({
    required this.id,
    required this.title,
    required this.description,
    required this.videoUrl,
    this.isCompleted = false,
  });

  Lesson copyWith({bool? isCompleted}) {
    return Lesson(
      id: id,
      title: title,
      description: description,
      videoUrl: videoUrl,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}

class Course {
  final String id;
  final String title;
  final String description;
  final String category; // 'word' | 'excel' | 'powerpoint'
  final String thumbnailUrl;
  final String level;
  final int moduleCount;
  final String duration;
  final double progress;
  final bool isCompleted;
  final String? certificateUrl;
  final List<Lesson> lessons;

  Course({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.thumbnailUrl,
    required this.level,
    required this.moduleCount,
    required this.duration,
    required this.progress,
    required this.isCompleted,
    this.certificateUrl,
    required this.lessons,
  });

  Course copyWith({
    String? id,
    String? title,
    String? description,
    String? category,
    String? thumbnailUrl,
    String? level,
    int? moduleCount,
    String? duration,
    double? progress,
    bool? isCompleted,
    String? certificateUrl,
    List<Lesson>? lessons,
  }) {
    return Course(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      level: level ?? this.level,
      moduleCount: moduleCount ?? this.moduleCount,
      duration: duration ?? this.duration,
      progress: progress ?? this.progress,
      isCompleted: isCompleted ?? this.isCompleted,
      certificateUrl: certificateUrl ?? this.certificateUrl,
      lessons: lessons ?? this.lessons,
    );
  }
}
