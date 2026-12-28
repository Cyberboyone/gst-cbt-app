import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/material.dart';
import '../config/theme.dart';
import '../config/constants.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AppThemeScope.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('About ${AppConstants.appName}', style: const TextStyle(fontWeight: FontWeight.w800, color: AppColors.primary)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 22.0, vertical: 12.0),
          children: [
            const SizedBox(height: 12.0),
            Center(
              child: Column(
                children: [
                  Container(
                    width: 72.0,
                    height: 72.0,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Image.asset(
                      'assets/icon.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 16.0),
                  Text(
                    AppConstants.appName,
                    style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.w800, color: AppColors.textPrimary),
                  ),
                  const SizedBox(height: 4.0),
                  Text(
                    'Version ${AppConstants.appVersion}',
                    style: TextStyle(fontSize: 13.0, color: AppColors.textSecondary),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32.0),
            
            const Text(
              'App Purpose',
              style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary, fontSize: 15.0),
            ),
            const SizedBox(height: 8.0),
            Text(
              '${AppConstants.appName} is a specialized computer-based test training platform crafted for Nigerian university undergraduates studying General Studies (GST) courses. It provides complete offline support for taking exam simulations, and analyzing performance metrics over time.',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 13.0, height: 1.45),
            ),
            const SizedBox(height: 24.0),

            const Text(
              'Key Features',
              style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary, fontSize: 15.0),
            ),
            const SizedBox(height: 8.0),
            _buildFeatureBullet('Offline Practice Mode', 'Review questions with instant answer explanations.'),
            _buildFeatureBullet('Mock Exam Timer', 'Match real CBT exam duration to build speed and accuracy.'),
            _buildFeatureBullet('Gamification Engine', 'Earn coins, accumulate XP, and achieve streak milestones.'),
            _buildFeatureBullet('Study Notes Manager', 'Download lecture summaries for off-grid reading.'),
            const SizedBox(height: 24.0),

            const Text(
              'Support & Feedback',
              style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary, fontSize: 15.0),
            ),
            const SizedBox(height: 8.0),
            Text(
              'Encountered a bug or have questions/suggestions? Please reach out to us:',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 13.0, height: 1.4),
            ),
            const SizedBox(height: 8.0),
            GestureDetector(
              onTap: () async {
                final uri = Uri.parse('tel:${AppConstants.contactPhoneIntl}');
                final launched = await launchUrl(uri);
                if (!launched && context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Call us on ${AppConstants.contactPhone}')),
                  );
                }
              },
              child: Row(
                children: [
                  const Icon(Icons.call_outlined, size: 16.0, color: AppColors.accent),
                  const SizedBox(width: 6.0),
                  Text(
                    AppConstants.contactPhone,
                    style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.accent, fontSize: 14.0),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12.0),
            GestureDetector(
              onTap: () async {
                final uri = Uri.parse(AppConstants.privacyPolicyUrl);
                final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
                if (!launched && context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Could not open the Privacy Policy')),
                  );
                }
              },
              child: Row(
                children: [
                  const Icon(Icons.privacy_tip_outlined, size: 16.0, color: AppColors.accent),
                  const SizedBox(width: 6.0),
                  Text(
                    'Privacy Policy',
                    style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.accent, fontSize: 14.0),
                  ),
                ],
              ),
            ),

          ],
        ),
      ),
    );
  }

  Widget _buildFeatureBullet(String title, String desc) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('\u2022 ', style: TextStyle(color: AppColors.accent, fontWeight: FontWeight.bold, fontSize: 16.0)),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: TextStyle(fontFamily: 'Nunito', fontSize: 13.0, color: AppColors.textSecondary),
                children: [
                  TextSpan(text: '$title: ', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                  TextSpan(text: desc),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
