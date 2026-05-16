import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:officelearn/constants/app_colors.dart';
import 'package:officelearn/constants/app_routes.dart';
import 'package:officelearn/models/course.dart';

class CourseCardWidget extends StatelessWidget {
  final Course course;
  final VoidCallback onTap;

  const CourseCardWidget({
    super.key,
    required this.course,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 140,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: course.category == 'word'
                      ? [AppColors.homeGradientStart, AppColors.lightBlue]
                      : course.category == 'excel'
                          ? [const Color(0xFF388E3C), const Color(0xFF66BB6A)]
                          : [const Color(0xFFF57C00), const Color(0xFFFFB74D)],
                ),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
              ),
              child: Center(
                child: Icon(
                  course.category == 'word'
                      ? Icons.description
                      : course.category == 'excel'
                          ? Icons.table_chart
                          : Icons.slideshow,
                  size: 64,
                  color: AppColors.white.withOpacity(0.9),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          course.title,
                          style: GoogleFonts.roboto(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: AppColors.black,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: course.isCompleted
                              ? AppColors.success.withOpacity(0.1)
                              : AppColors.primaryBlue.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          course.isCompleted ? 'Selesai' : course.level,
                          style: GoogleFonts.roboto(
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            color: course.isCompleted ? AppColors.success : AppColors.primaryBlue,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    course.description,
                    style: GoogleFonts.roboto(
                      fontSize: 13,
                      color: AppColors.softGrey,
                      height: 1.5,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.schedule, size: 14, color: AppColors.softGrey),
                          const SizedBox(width: 4),
                          Text(
                            course.duration,
                            style: GoogleFonts.roboto(fontSize: 12, color: AppColors.softGrey),
                          ),
                          const SizedBox(width: 12),
                          const Icon(Icons.list_alt, size: 14, color: AppColors.softGrey),
                          const SizedBox(width: 4),
                          Text(
                            '${course.moduleCount} modul',
                            style: GoogleFonts.roboto(fontSize: 12, color: AppColors.softGrey),
                          ),
                        ],
                      ),
                      Text(
                        '${(course.progress * 100).toInt()}%',
                        style: GoogleFonts.roboto(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.primaryBlue),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  LinearPercentIndicator(
                    lineHeight: 6,
                    percent: course.progress.clamp(0.0, 1.0),
                    backgroundColor: AppColors.lightGrey.withOpacity(0.3),
                    progressColor: AppColors.primaryBlue,
                    barRadius: const Radius.circular(3),
                    padding: EdgeInsets.zero,
                    animation: true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class RecommendedCourseCard extends StatelessWidget {
  final Course course;
  const RecommendedCourseCard({
    super.key,
    required this.course,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primaryBlue.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: AppColors.primaryBlue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              course.category == 'word'
                  ? Icons.description
                  : course.category == 'excel'
                      ? Icons.table_chart
                      : Icons.slideshow,
              color: AppColors.primaryBlue,
              size: 28,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  course.title,
                  style: GoogleFonts.roboto(fontSize: 14, fontWeight: FontWeight.w600),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      course.level,
                      style: GoogleFonts.roboto(fontSize: 12, color: AppColors.softGrey),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${course.moduleCount} · ${course.duration}',
                      style: GoogleFonts.roboto(fontSize: 12, color: AppColors.softGrey),
                    ),
                  ],
                ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pushNamed(
              context,
              AppRoutes.courseDetail,
              arguments: course.id,
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryBlue,
              foregroundColor: AppColors.white,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              textStyle: GoogleFonts.roboto(fontSize: 12, fontWeight: FontWeight.w500),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: const Text('Mulai'),
          ),
        ],
      ),
    );
  }
}
