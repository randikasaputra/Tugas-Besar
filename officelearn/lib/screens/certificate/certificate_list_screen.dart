import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:officelearn/constants/app_colors.dart';
import 'package:officelearn/constants/app_routes.dart';
import 'package:provider/provider.dart';
import 'package:officelearn/providers/course_provider.dart';
import 'package:officelearn/models/certificate.dart';
import 'package:officelearn/widgets/common_widgets.dart';

class CertificateListScreen extends StatelessWidget {
  const CertificateListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final certProvider = context.watch<CertificateProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text('Sertifikat Saya', style: GoogleFonts.roboto(fontWeight: FontWeight.w600)),
        backgroundColor: AppColors.white,
        elevation: 0,
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(2),
          child: Divider(height: 2, thickness: 1, color: AppColors.lightGrey),
        ),
      ),
      body: certProvider.certificates.isEmpty
          ? const EmptyStateWidget(
              icon: '📜',
              title: 'Belum Ada Sertifikat',
              description: 'Selesaikan course dan kuis untuk mendapatkan sertifikat!',
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: certProvider.certificates.length,
              itemBuilder: (context, index) {
                final cert = certProvider.certificates[index];
                return CertificateCardWidget(certificate: cert);
              },
            ),
    );
  }
}

class CertificateDetailScreen extends StatelessWidget {
  const CertificateDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    final cert = args['certificate'] as Certificate;

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 300,
              color: const Color(0xFFF8F6EC),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: Colors.amber.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.emoji_events, size: 50, color: Colors.amber),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'SERTIFIKAT PENCAPAIAN',
                      style: GoogleFonts.roboto(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: AppColors.softGrey,
                        letterSpacing: 4,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      cert.isPassed ? 'Diberikan Kepada' : '',
                      style: GoogleFonts.roboto(
                        fontSize: 14,
                        color: AppColors.softGrey,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      cert.userName,
                      style: GoogleFonts.roboto(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppColors.black,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      cert.courseTitle,
                      style: GoogleFonts.roboto(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: AppColors.primaryBlue,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: cert.isPassed ? AppColors.success.withOpacity(0.1) : AppColors.error.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        'Skor: ${cert.score} poin - ${cert.isPassed ? 'Lulus' : 'Tidak Lulus'}',
                        style: GoogleFonts.roboto(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: cert.isPassed ? AppColors.success : AppColors.error,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.offWhite,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.date_range, color: AppColors.primaryBlue),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Tanggal Selesai', style: GoogleFonts.roboto(fontSize: 12, color: AppColors.softGrey)),
                            Text(
                              '${cert.completedAt.day}/${cert.completedAt.month}/${cert.completedAt.year}',
                              style: GoogleFonts.roboto(fontSize: 15, fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => CustomSnackBar.show(context, 'Sertifikat diunduh!'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryBlue,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          child: Text('Unduh', style: GoogleFonts.roboto(fontWeight: FontWeight.w600)),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => CustomSnackBar.show(context, 'Berbagi sertifikat!'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          child: Text('Bagikan', style: GoogleFonts.roboto(fontWeight: FontWeight.w500, color: AppColors.primaryBlue)),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pushReplacementNamed(context, AppRoutes.certificate),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          child: const Text('Kembali ke Sertifikat'),
                        ),
                      ),
                    ],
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

class CertificateCardWidget extends StatelessWidget {
  final Certificate certificate;

  const CertificateCardWidget({
    super.key,
    required this.certificate,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          '/certificateDetail',
          arguments: {'certificate': certificate},
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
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
        child: Row(
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: Colors.amber.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.emoji_events, color: Colors.amber, size: 36),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    certificate.courseTitle,
                    style: GoogleFonts.roboto(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: AppColors.black,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    certificate.userName,
                    style: GoogleFonts.roboto(fontSize: 13, color: AppColors.softGrey),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: certificate.isPassed
                              ? AppColors.success.withOpacity(0.1)
                              : AppColors.error.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          '${certificate.score} poin',
                          style: GoogleFonts.roboto(
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            color: certificate.isPassed ? AppColors.success : AppColors.error,
                          ),
                        ),
                      ),
                      const Spacer(),
                      const Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.lightGrey),
                    ],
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
