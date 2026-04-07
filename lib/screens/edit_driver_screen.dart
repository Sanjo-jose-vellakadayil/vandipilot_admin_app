import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/document_upload_box.dart';
import 'package:go_router/go_router.dart';

class EditDriverScreen extends StatelessWidget {
  final String driverId;

  const EditDriverScreen({super.key, required this.driverId});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'Edit Profile',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
        backgroundColor: AppColors.surface.withValues(alpha: 0.8),
        elevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
      body: ListView(
        padding: const EdgeInsets.only(left: 24, right: 24, bottom: 120, top: 16),
        children: [
          // Profile Picture Editor
          Center(
            child: Column(
              children: [
                Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    Container(
                      width: 128,
                      height: 128,
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainerLow,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.surfaceContainerLowest,
                          width: 4,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                      child: const Center(
                        child: Icon(Icons.person, size: 64, color: AppColors.primary),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: const Icon(Icons.photo_camera, size: 16, color: Colors.white),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  'UPDATE PROFILE PHOTO',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: AppColors.onPrimaryContainer,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          // Personal Information Section
          _buildSectionHeader(theme, 'Personal Information'),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLowest,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Column(
              children: [
                CustomTextField(
                  label: 'Full Name',
                  hintText: 'e.g. Alexander Pierce',
                  initialValue: 'Arjun Malhotra',
                ),
                SizedBox(height: 20),
                CustomTextField(
                  label: 'Phone Number',
                  hintText: '+91 (555) 000-0000',
                  initialValue: '+91 98765 43210',
                  prefixIcon: Icons.call,
                  keyboardType: TextInputType.phone,
                ),
                SizedBox(height: 20),
                CustomTextField(
                  label: 'Years of Experience',
                  hintText: '5',
                  initialValue: '8',
                  prefixIcon: Icons.history_edu,
                  keyboardType: TextInputType.number,
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          // Identity Section
          _buildSectionHeader(theme, 'Identity & Credentials'),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLowest,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Column(
              children: [
                CustomTextField(
                  label: 'Driving License Number',
                  hintText: 'ABC-12345-XYZ',
                  prefixIcon: Icons.badge,
                  initialValue: 'DL-1420230045678',
                ),
                SizedBox(height: 20),
                CustomTextField(
                  label: 'AADHAAR NUMBER',
                  hintText: '1234 5678 9012',
                  prefixIcon: Icons.fingerprint,
                  keyboardType: TextInputType.number,
                  initialValue: '5432 1234 8901',
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          // Document Upload Section
          _buildSectionHeader(theme, 'Compliance Documents'),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: const [
                Expanded(
                  child: DocumentUploadBox(
                    title: 'Driving License',
                    subtitle: 'Front & Back View',
                    icon: Icons.badge,
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: DocumentUploadBox(
                    title: 'Aadhaar Card',
                    subtitle: 'Re-upload needed',
                    icon: Icons.fingerprint,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomSheet: Container(
        padding: const EdgeInsets.all(24),
        color: AppColors.surface.withValues(alpha: 0.9),
        child: SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.secondary,
              foregroundColor: Colors.white,
              elevation: 4,
              shadowColor: AppColors.secondary.withValues(alpha: 0.5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            onPressed: () {},
            icon: const Icon(Icons.save),
            label: const Text(
              'SAVE CHANGES',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(ThemeData theme, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 24,
            decoration: BoxDecoration(
              color: AppColors.secondaryFixed,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            title,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: AppColors.onPrimaryFixed,
            ),
          ),
        ],
      ),
    );
  }
}
