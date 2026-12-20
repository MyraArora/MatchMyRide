import 'package:flutter/material.dart';
import 'package:matchmyride/widgets/common_app_bar.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: commonAppBar(
        title: 'About Us',
      ),
      body: const SafeArea(
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Column(mainAxisAlignment: MainAxisAlignment.start, children: [
            ListTile(
              title: Text(
                'About Us',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                'Welcome to Match My Ride, your partner in sustainable and convenient commuting! Our mission is to connect individuals with similar routes to promote eco-friendly, cost-efficient, and enjoyable travel experiences.',
                style: TextStyle(
                  fontSize: 14,
                ),
              ),
            ),
            ListTile(
              title: Text(
                'Why Choose Us?',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                'Sustainability: Reduce traffic and carbon emissions by carpooling.\nCommunity: Build connections with like-minded commuters.\nConvenience: Intelligent algorithms match you with compatible partners seamlessly.',
                style: TextStyle(
                  fontSize: 14,
                ),
              ),
            ),
            ListTile(
              subtitle: Text(
                'Join us today and transform your commute into a positive impact on the planet and your daily life.',
                style: TextStyle(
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
