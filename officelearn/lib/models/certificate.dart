class Certificate {
  final String id;
  final String courseId;
  final String courseTitle;
  final String userName;
  final DateTime completedAt;
  final int score;
  final bool isPassed;
  final String? imageUrl;
  final DateTime? downloadedAt;
  final DateTime? sharedAt;

  Certificate({
    required this.id,
    required this.courseId,
    required this.courseTitle,
    required this.userName,
    required this.completedAt,
    required this.score,
    required this.isPassed,
    this.imageUrl,
    this.downloadedAt,
    this.sharedAt,
  });

  Certificate copyWith({
    String? id,
    String? courseId,
    String? courseTitle,
    String? userName,
    DateTime? completedAt,
    int? score,
    bool? isPassed,
    String? imageUrl,
    DateTime? downloadedAt,
    DateTime? sharedAt,
  }) {
    return Certificate(
      id: id ?? this.id,
      courseId: courseId ?? this.courseId,
      courseTitle: courseTitle ?? this.courseTitle,
      userName: userName ?? this.userName,
      completedAt: completedAt ?? this.completedAt,
      score: score ?? this.score,
      isPassed: isPassed ?? this.isPassed,
      imageUrl: imageUrl ?? this.imageUrl,
      downloadedAt: downloadedAt ?? this.downloadedAt,
      sharedAt: sharedAt ?? this.sharedAt,
    );
  }
}
