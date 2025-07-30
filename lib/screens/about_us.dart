import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  Widget sectionTitle(String title) {
    return Row(
      children: [
        const Icon(LucideIcons.chevronRight, color: Color.fromARGB(255, 118, 222, 86)),
        const SizedBox(width: 6),
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Color.fromARGB(255, 29, 91, 2),
          ),
        ),
      ],
    );
  }

  Widget sectionText(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 8.0, bottom: 20.0),
      child: Text(
        text,
        style: const TextStyle(fontSize: 16, height: 1.5, color: Colors.black87),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 118, 222, 86),
        centerTitle: true,
        title: const Text('About Us', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome to Glamour Home — where elegance meets everyday living.',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 29, 91, 2),
              ),
              textAlign: TextAlign.left,
            ),
            const SizedBox(height: 12),
            const Text(
              'At Glamour Home, we specialize in helping you discover your perfect living space. From modern apartments in vibrant neighborhoods to serene family homes in peaceful suburbs, we combine expertise with elegance to deliver properties that feel like home.',
              style: TextStyle(fontSize: 16, height: 1.6, color: Colors.black87),
            ),

            const SizedBox(height: 30),

            sectionTitle('Mission'),
            sectionText(
              'To redefine the home rental and buying experience by offering premium, personalized, and professional real estate services. Glamour Home is committed to trust, quality, and comfort in every property we present.',
            ),

            sectionTitle('Vision'),
            sectionText(
              'To become Albania’s most trusted real estate brand by making luxury, warmth, and security accessible to all families looking for their ideal home.',
            ),

            sectionTitle('Our Story'),
            sectionText(
              'Founded in 2023, Glamour Home began as a passion project with a vision to elevate real estate services in Albania. With a growing team and loyal clients, we’ve helped hundreds find a place they truly call home.',
            ),

            sectionTitle('Meet Our Team'),
            sectionText(
              'We are a team of dedicated realtors, interior designers, and customer service professionals who bring heart, style, and support into every step of your home journey. We’re not just selling homes — we’re building lifestyles.',
            ),
          ],
        ),
      ),
    );
  }
}
