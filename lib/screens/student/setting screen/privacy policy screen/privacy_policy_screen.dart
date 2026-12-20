import 'package:flutter/material.dart';
import 'package:matchmyride/widgets/common_app_bar.dart';

import '../../../../constant.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: commonAppBar(
        title: 'Privacy Policy',
      ),
      body: const SafeArea(
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            ListTile(
              title: Text(
                'Last Updated: 2nd January, 2025',
                style: TextStyle(
                  color: black,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              subtitle: Text(
                'Match My Ride is committed to protecting your privacy. This Privacy Policy explains how we collect, use, and safeguard your personal information when you use our app, Match My Ride (the "App"). By using the App, you agree to the terms of this Privacy Policy.',
                style: TextStyle(
                  color: black,
                  fontSize: 14,
                ),
              ),
            ),
            ListTile(
              title: Text(
                '1. Information We Collect',
                style: TextStyle(
                  color: black,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              subtitle: Text(
                'We may collect the following types of information:\na. Personal Information\nName\nEmail address\nPhone number\nGender\nHome and office locations\nb. Non-Personal Information\nDevice information (e.g., model, operating system)\nApp usage data\nIP address\nc. Location Data\nWe collect your location data to provide route-matching services. This data is collected only when you actively use the App and give your consent.',
                style: TextStyle(
                  color: black,
                  fontSize: 14,
                ),
              ),
            ),
            ListTile(
              title: Text(
                '2. How We Use Your Information',
                style: TextStyle(
                  color: black,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              subtitle: Text(
                'We use your information for the following purposes:\nTo match you with suitable carpool partners based on your preferences.\nTo improve and personalize your experience on the App.\nTo send you notifications and updates related to your carpool matches.\nTo enhance the security and functionality of the App.\nTo comply with legal obligations.',
                style: TextStyle(
                  color: black,
                  fontSize: 14,
                ),
              ),
            ),
            ListTile(
              title: Text(
                '3. How We Share Your Information',
                style: TextStyle(
                  color: black,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              subtitle: Text(
                'We do not sell your personal information to third parties. However, we may share your information in the following cases:\nWith carpool partners: Basic details like name, gender, and home/office locations may be shared to facilitate matching. We only share your details with ID-verified users.\nWith service providers: We may share data with trusted service providers who assist us in operating the App.\nFor legal reasons: We may disclose your information if required by law or to protect our legal rights.',
                style: TextStyle(
                  color: black,
                  fontSize: 14,
                ),
              ),
            ),
            ListTile(
              title: Text(
                '4. Data Security',
                style: TextStyle(
                  color: black,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              subtitle: Text(
                'We use industry-standard security measures to protect your information. However, no method of data transmission or storage is 100% secure. By using the App, you acknowledge and accept this risk.',
                style: TextStyle(
                  color: black,
                  fontSize: 14,
                ),
              ),
            ),
            ListTile(
              title: Text(
                '5. Your Rights',
                style: TextStyle(
                  color: black,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              subtitle: Text(
                'You have the following rights regarding your data:\nAccess: Request access to your personal information.\nCorrection: Update or correct inaccurate information.\nDeletion: Request deletion of your data, subject to legal requirements.\nData Portability: Request a copy of your data in a portable format.\nWithdraw Consent: Withdraw consent for location tracking or other data collection.\nTo exercise your rights, contact us at [email address].',
                style: TextStyle(
                  color: black,
                  fontSize: 14,
                ),
              ),
            ),
            ListTile(
              title: Text(
                '6. Third-Party Links',
                style: TextStyle(
                  color: black,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              subtitle: Text(
                'The App may contain links to third-party websites or services. We are not responsible for the privacy practices of these third parties. We encourage you to review their privacy policies.',
                style: TextStyle(
                  color: black,
                  fontSize: 14,
                ),
              ),
            ),
            ListTile(
              title: Text(
                '7. Children\'s Privacy',
                style: TextStyle(
                  color: black,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              subtitle: Text(
                'The App is not intended for users under the age of 13. We do not knowingly collect information from children under 13. If you believe we have collected such information, contact us immediately.',
                style: TextStyle(
                  color: black,
                  fontSize: 14,
                ),
              ),
            ),
            ListTile(
              title: Text(
                '8. Changes to This Privacy Policy',
                style: TextStyle(
                  color: black,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              subtitle: Text(
                'We may update this Privacy Policy from time to time. We will notify you of significant changes by posting the new policy in the App. Your continued use of the App after such updates constitutes your acceptance of the changes.',
                style: TextStyle(
                  color: black,
                  fontSize: 14,
                ),
              ),
            ),
            ListTile(
              title: Text(
                '9. Contact Us',
                style: TextStyle(
                  color: black,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              subtitle: Text(
                'If you have any questions about these Terms, please contact us at:\nEmail: myraarora6@gmail.com\nPhone: 9818879622',
                style: TextStyle(
                  color: black,
                  fontSize: 14,
                ),
              ),
            ),
            ListTile(
              subtitle: Text(
                'Thank you for trusting Match My Ride to connect you with reliable carpool partners!!',
                style: TextStyle(
                  color: black,
                  fontSize: 14,
                ),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
