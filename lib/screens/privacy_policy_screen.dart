import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 118, 222, 86), // Ngjyra blu për AppBar
        centerTitle: true, // Qendon titullin
        title: Text(
          'Privacy Policy',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle('What Data We Get'),
            _buildParagraph(
              'We collect certain data from you directly, like information you enter yourself, data about your consumption of content, and data from third-party platforms you connect with VirtualAcademy. We also collect some data automatically, like information about your device and what parts of our Services you interact with or spend time using. All data listed in this section is subject to the following processing activities: collecting, recording, structuring, storing, altering, retrieving, encrypting, pseudonymizing, erasing, combining, and transmitting.',
            ),
            _buildSectionTitle('How We Get Data About You'),
            _buildParagraph(
              'We use tools like cookies, web beacons, and similar tracking technologies to gather the data listed above. Some of these tools offer you the ability to opt out of data.\n\n'
              'VirtualAcademy uses the following types of Data Collection Tools for the purposes described:\n\n'
              'Strictly Necessary: These tools enable you to access the site, provide basic functionality, secure the site, and prevent abuse.\n\n'
              'Functional: These tools remember your preferences and customize content.\n\n'
              'Performance: These tools help measure and improve the Services.\n\n'
              'Advertising: These tools are used to deliver relevant ads based on your data.',
            ),
            _buildSectionTitle('Security'),
            _buildParagraph(
              'We use appropriate security based on the type and sensitivity of data being stored. As with any internet-enabled system, there is always a risk of unauthorized access, so it’s important to protect your password and to contact us if you suspect any unauthorized access to your account.',
            ),
            _buildSectionTitle('Your Rights'),
            _buildParagraph(
              'You have certain rights around the use of your data, including opting out of promotional emails and third-party data collection. You can update or terminate your account, and contact us for personal data requests. Parents can also contact us to remove data collected about children.',
            ),
            _buildSectionTitle('Your Choices About the Use of Your Data'),
            _buildParagraph(
              'You can choose not to provide certain data, but that may limit functionality. To stop promotional emails, use the unsubscribe link or change email preferences. Regardless, we will still send essential service updates.\n\n'
              'You may opt out of certain tools depending on your region (e.g. EEA, Japan) or browser/device settings. To learn more, visit https://cookiepedia.co.uk/how-to-manage-cookies. You can control advertising and analytics tools through their respective opt-out pages.\n\n'
              'If you have any questions, contact us at privacy@VirtualAcademy.com.',
            ),
            _buildSectionTitle('Questions'),
            _buildParagraph(
              'If you have any questions, concerns, or disputes regarding our Privacy Policy, please contact our privacy team at VirtualAcademy@gmail.com.',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 20.0, bottom: 8.0),
      child: Text(
        text,
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildParagraph(String text) {
    return Text(text, style: TextStyle(fontSize: 16, height: 1.5));
  }
}