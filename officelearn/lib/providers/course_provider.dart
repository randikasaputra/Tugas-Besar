import 'package:flutter/material.dart';
import '../models/course.dart';
import '../models/certificate.dart';
import '../services/dummy_data_service.dart';

class CourseProvider extends ChangeNotifier {
  List<Course> _courses = [];
  Course? _selectedCourse;
  String _filter = 'all';
  String _searchQuery = '';

  List<Course> get courses => _courses;
  Course? get selectedCourse => _selectedCourse;
  String get filter => _filter;
  String get searchQuery => _searchQuery;

  CourseProvider() {
    _courses = DummyDataService.courses;
  }

  void setFilter(String filter) {
    _filter = filter;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  List<Course> getFilteredCourses() {
    var filtered = _courses;

    if (_filter != 'all') {
      filtered = filtered.where((c) => c.category == _filter).toList();
    }

    if (_searchQuery.isNotEmpty) {
      filtered = filtered
          .where((c) =>
              c.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
              c.description.toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();
    }

    return filtered;
  }

  Course? getCourseById(String id) {
    return _courses.firstWhere((c) => c.id == id);
  }

  void selectCourse(String id) {
    _selectedCourse = getCourseById(id);
    notifyListeners();
  }

  void updateLessonProgress(String courseId, String lessonId) {
    final index = _courses.indexWhere((c) => c.id == courseId);
    if (index != -1) {
      final course = _courses[index];
      final lessonIndex = course.lessons.indexWhere((l) => l.id == lessonId);
      if (lessonIndex != -1) {
        final updatedLessons = List<Lesson>.from(course.lessons);
        updatedLessons[lessonIndex] =
            updatedLessons[lessonIndex].copyWith(isCompleted: true);

        final completedCount = updatedLessons.where((l) => l.isCompleted).length;
        final newProgress = completedCount / updatedLessons.length;

        _courses[index] = course.copyWith(
          lessons: updatedLessons,
          progress: newProgress,
        );
        notifyListeners();
      }
    }
  }

  void markCourseCompleted(String courseId) {
    final index = _courses.indexWhere((c) => c.id == courseId);
    if (index != -1) {
      final course = _courses[index];
      final updatedLessons = course.lessons.map((l) => l.copyWith(isCompleted: true)).toList();
      _courses[index] = course.copyWith(
        lessons: updatedLessons,
        progress: 1.0,
        isCompleted: true,
      );
      notifyListeners();
    }
  }
}

class CertificateProvider extends ChangeNotifier {
  List<Certificate> _certificates = [];

  List<Certificate> get certificates => _certificates;

  CertificateProvider() {
    final now = DateTime(2025, 4, 15);
    _certificates = [
      Certificate(
        id: 'cert-1',
        courseId: 'word-1',
        courseTitle: 'Microsoft Word: Dasar-Dasar',
        userName: 'User',
        completedAt: now,
        score: 90,
        isPassed: true,
      ),
      Certificate(
        id: 'cert-2',
        courseId: 'excel-1',
        courseTitle: 'Microsoft Excel: Rumus & Analisis',
        userName: 'User',
        completedAt: now,
        score: 85,
        isPassed: true,
      ),
    ];
  }

  void addCertificate(Certificate certificate) {
    _certificates.add(certificate);
    notifyListeners();
  }
}
