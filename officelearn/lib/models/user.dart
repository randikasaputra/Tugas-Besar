class User {
  final String id;
  final String name;
  final String email;
  final String? photoUrl;
  final int totalCourses;
  final int completedCourses;
  final double progressPercent;

  User({
    this.id = '',
    this.name = '',
    this.email = '',
    this.photoUrl,
    this.totalCourses = 0,
    this.completedCourses = 0,
    this.progressPercent = 0.0,
  });

  User copyWith({
    String? id,
    String? name,
    String? email,
    String? photoUrl,
    int? totalCourses,
    int? completedCourses,
    double? progressPercent,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      photoUrl: photoUrl ?? this.photoUrl,
      totalCourses: totalCourses ?? this.totalCourses,
      completedCourses: completedCourses ?? this.completedCourses,
      progressPercent: progressPercent ?? this.progressPercent,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'photoUrl': photoUrl,
      'totalCourses': totalCourses,
      'completedCourses': completedCourses,
      'progressPercent': progressPercent,
    };
  }

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      photoUrl: json['photoUrl'],
      totalCourses: json['totalCourses'] ?? 0,
      completedCourses: json['completedCourses'] ?? 0,
      progressPercent: (json['progressPercent'] ?? 0.0).toDouble(),
    );
  }
}
