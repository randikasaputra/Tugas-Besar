import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:officelearn/constants/app_colors.dart';
import 'package:officelearn/constants/app_routes.dart';
import 'package:officelearn/providers/auth_provider.dart';
import 'package:officelearn/providers/theme_provider.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  void _handleLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Konfirmasi Keluar'),
        content: const Text('Apakah kamu yakin ingin keluar?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              context.read<AuthProvider>().logout();
              Navigator.pushReplacementNamed(context, AppRoutes.login);
            },
            child: const Text('Keluar', style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final themeProvider = context.watch<ThemeProvider>();
    final user = authProvider.user;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            backgroundColor: AppColors.primaryBlue,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [AppColors.homeGradientStart, AppColors.homeGradientEnd],
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(40),
                        border: Border.all(color: AppColors.white, width: 4),
                      ),
                      child: Center(
                        child: Text(
                          user.name.isNotEmpty ? user.name[0].toUpperCase() : 'U',
                          style: GoogleFonts.roboto(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryBlue,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      user.name,
                      style: GoogleFonts.roboto(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.white,
                      ),
                    ),
                    Text(
                      user.email,
                      style: GoogleFonts.roboto(
                        fontSize: 13,
                        color: AppColors.white.withOpacity(0.8),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Row(
                    children: [
                      _buildProfileStat(Icons.book, user.totalCourses, 'Total Kursus'),
                      const SizedBox(width: 12),
                      _buildProfileStat(
                        Icons.check_circle,
                        user.completedCourses,
                        'Selesai',
                      ),
                      const SizedBox(width: 12),
                      _buildProfileStat(
                        Icons.timer,
                        (user.totalCourses * 2),
                        'Jam Belajar',
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),
                  Text(
                    'Pengaturan',
                    style: GoogleFonts.roboto(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.black,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildTile(
                    icon: Icons.person_outline,
                    label: 'Edit Profil',
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.lightGrey),
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ),
          SliverFillRemaining(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Divider(),
                  const SizedBox(height: 12),
                  _buildTile(
                    icon: Icons.dark_mode_outlined,
                    label: 'Mode Gelap',
                    trailing: Switch.adaptive(
                      value: themeProvider.isDarkMode,
                      onChanged: (value) => themeProvider.toggleTheme(value),
                      activeColor: AppColors.primaryBlue,
                    ),
                    onTap: () => themeProvider.toggleTheme(!themeProvider.isDarkMode),
                  ),
                  _buildTile(
                    icon: Icons.info_outline,
                    label: 'Tentang Aplikasi',
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.lightGrey),
                    onTap: () => showAboutDialog(
                      context: context,
                      applicationName: 'OfficeLearn',
                      applicationVersion: '1.0.0',
                      applicationIcon: const Icon(Icons.tablet_mac, color: AppColors.primaryBlue),
                      children: [
                        Text(
                          'Platform pembelajaran Microsoft Office (Word, Excel, PowerPoint) terbaik untuk pemula.',
                          style: GoogleFonts.roboto(color: AppColors.darkGrey),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () => _handleLogout(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.error,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      minimumSize: const Size(double.infinity, 48),
                    ),
                    child: Text(
                      'Keluar',
                      style: GoogleFonts.roboto(fontWeight: FontWeight.w600, color: AppColors.white),
                    ),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileStat(IconData icon, int value, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Icon(icon, color: AppColors.primaryBlue, size: 22),
            const SizedBox(height: 8),
            Text(
              '$value',
              style: GoogleFonts.roboto(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.black),
            ),
            Text(
              label,
              style: GoogleFonts.roboto(fontSize: 11, color: AppColors.softGrey),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTile({
    required IconData icon,
    required String label,
    required Widget trailing,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.primaryBlue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, size: 18, color: AppColors.primaryBlue),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: GoogleFonts.roboto(fontSize: 15, fontWeight: FontWeight.w500),
              ),
            ),
            trailing,
          ],
        ),
      ),
    );
  }
}
