import 'package:flutter/material.dart';

import '../../../../constant.dart';
import '../../../../widgets/common_app_bar.dart';

class TermAndConditionScreen extends StatelessWidget {
  const TermAndConditionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: commonAppBar(
        title: 'Term and Condition',
      ),
      body: const SafeArea(
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ListTile(
                title: Text(
                  'Last Updated: 12/11/2024',
                  style: TextStyle(
                    color: black,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                subtitle: Text(
                  'Welcome to Match My Ride ("the App"). By accessing or using the App, you agree to be bound by these Terms & Conditions ("Terms"). If you do not agree to these Terms, please do not use the App.',
                  style: TextStyle(
                    color: black,
                    fontSize: 14,
                  ),
                ),
              ),
              ListTile(
                title: Text(
                  '1. Eligibility',
                  style: TextStyle(
                    color: black,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                subtitle: Text(
                  'To use the App, you must:\nBe at least 18 years old, or have parental/guardian consent if under 18.\nProvide accurate and complete information during registration.\nComply with all applicable laws and these Terms.',
                  style: TextStyle(
                    color: black,
                    fontSize: 14,
                  ),
                ),
              ),
              ListTile(
                title: Text(
                  '2. Account Registration',
                  style: TextStyle(
                    color: black,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                subtitle: Text(
                  'You must create an account to use the App\'s services.\nYou are responsible for maintaining the confidentiality of your account credentials.\nNotify us immediately of any unauthorized use of your account.\nWe reserve the right to suspend or terminate accounts that violate these Terms.',
                  style: TextStyle(
                    color: black,
                    fontSize: 14,
                  ),
                ),
              ),
              ListTile(
                title: Text(
                  '3. Services Provided',
                  style: TextStyle(
                    color: black,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                subtitle: Text(
                  'Match My Ride connects users for carpooling purposes by matching routes, preferences, and other factors. The App acts as a platform and does not provide transportation services or guarantee the reliability of users.',
                  style: TextStyle(
                    color: black,
                    fontSize: 14,
                  ),
                ),
              ),
              ListTile(
                title: Text(
                  '4. User Responsibilities',
                  style: TextStyle(
                    color: black,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                subtitle: Text(
                  'When using the App, you agree to:\nProvide accurate and up-to-date information.\nUse the App only for lawful purposes.\nTreat other users with respect and courtesy.\nNot engage in harassment, fraud, or any illegal activity.\nNot misuse the App, including by attempting to hack or disrupt its functionality.',
                  style: TextStyle(
                    color: black,
                    fontSize: 14,
                  ),
                ),
              ),
              ListTile(
                title: Text(
                  '5. Safety and Liability',
                  style: TextStyle(
                    color: black,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                subtitle: Text(
                  'You are solely responsible for your safety when carpooling with other users.\nWe recommend verifying the identity of your carpool partners and taking necessary precautions. Match My Ride is not liable for any disputes, accidents, or damages arising from carpooling arrangements.',
                  style: TextStyle(
                    color: black,
                    fontSize: 14,
                  ),
                ),
              ),
              ListTile(
                title: Text(
                  '6. Fees and Payments',
                  style: TextStyle(
                    color: black,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                subtitle: Text(
                  'The App may offer premium features or services for a fee.\nFees are non-refundable unless stated otherwise.\nWe reserve the right to change fees or introduce new charges with prior notice.',
                  style: TextStyle(
                    color: black,
                    fontSize: 14,
                  ),
                ),
              ),
              ListTile(
                title: Text(
                  '7. Privacy',
                  style: TextStyle(
                    color: black,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                subtitle: Text(
                  'Your use of the App is governed by our Privacy Policy. By using the App, you consent to the collection and use of your information as described in the Privacy Policy.',
                  style: TextStyle(
                    color: black,
                    fontSize: 14,
                  ),
                ),
              ),
              ListTile(
                title: Text(
                  '8. Intellectual Property',
                  style: TextStyle(
                    color: black,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                subtitle: Text(
                  'All content, logos, and designs in the App are owned by Match My Ride or its licensors.\nYou may not reproduce, distribute, or use any content without prior written consent.',
                  style: TextStyle(
                    color: black,
                    fontSize: 14,
                  ),
                ),
              ),
              ListTile(
                title: Text(
                  '9. Termination',
                  style: TextStyle(
                    color: black,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                subtitle: Text(
                  'We reserve the right to suspend or terminate your account or access to the App if you violate these Terms or engage in unlawful activities. Upon termination, you must cease all use of the App.',
                  style: TextStyle(
                    color: black,
                    fontSize: 14,
                  ),
                ),
              ),
              ListTile(
                title: Text(
                  '10. Disclaimers and Limitation of Liability',
                  style: TextStyle(
                    color: black,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                subtitle: Text(
                  'The App is provided "as is" without warranties of any kind.\nWe do not guarantee uninterrupted or error-free access to the App.',
                  style: TextStyle(
                    color: black,
                    fontSize: 14,
                  ),
                ),
              ),
              ListTile(
                title: Text(
                  '11. Changes to These Terms',
                  style: TextStyle(
                    color: black,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                subtitle: Text(
                  'We may update these Terms from time to time. Significant changes will be communicated through the App. Your continued use of the App after such updates constitutes your acceptance of the revised Terms.',
                  style: TextStyle(
                    color: black,
                    fontSize: 14,
                  ),
                ),
              ),
              ListTile(
                title: Text(
                  '12. Governing Law',
                  style: TextStyle(
                    color: black,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                subtitle: Text(
                  'These Terms are governed by and construed in accordance with the laws of India.. Any disputes will be resolved in the courts of India.',
                  style: TextStyle(
                    color: black,
                    fontSize: 14,
                  ),
                ),
              ),
              ListTile(
                title: Text(
                  '13. Contact Us',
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
                  'Thank you for choosing Match My Ride. Safe travels!',
                  style: TextStyle(
                    color: black,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
