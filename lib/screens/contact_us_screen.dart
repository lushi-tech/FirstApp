import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class ContactUsScreen extends StatefulWidget {
  const ContactUsScreen({super.key});

  @override
  _ContactUsScreenState createState() => _ContactUsScreenState();
}

class _ContactUsScreenState extends State<ContactUsScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _cardController = TextEditingController();
  final _facebookController = TextEditingController();
  final _instagramController = TextEditingController();
  final _messageController = TextEditingController();

  Future<void> sendEmail() async {
  const serviceId = 'service_j98a7kv';
  const templateId = 'template_6fa5ytg';
  const userId = 'IWvqOwOqpJtvN14A3';

  final url = Uri.parse('https://api.emailjs.com/api/v1.0/email/send');

  final response = await http.post(
    url,
    headers: {
      'origin': 'http://localhost',
      'Content-Type': 'application/json',
    },
    body: json.encode({
      'service_id': serviceId,
      'template_id': templateId,
      'user_id': userId,
      'template_params': {
        'from_name': _nameController.text,
        'from_email': _emailController.text,
        'phone': _phoneController.text,
        'card': _cardController.text,
        'facebook': _facebookController.text,
        'instagram': _instagramController.text,
        'message': _messageController.text,
      },
    }),
  );

  if (response.statusCode == 200) {
    print('Mesazhi u dërgua me sukses!');
  } else {
    print('Gabim gjatë dërgimit të mesazhit: ${response.body}');
  }
}


  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _cardController.dispose();
    _facebookController.dispose();
    _instagramController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  void _submitForm() async {
    if (_formKey.currentState!.validate()) {
        await sendEmail();
      showDialog(
        context: context,
        builder:
            (_) => AlertDialog(
              title: Text('Thank you!'),
              content: Text('Your message has been submitted.'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text('OK'),
                ),
              ],
            ),
      );

      _formKey.currentState!.reset();
      _nameController.clear();
      _emailController.clear();
      _phoneController.clear();
      _cardController.clear();
      _facebookController.clear();
      _instagramController.clear();
      _messageController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 118, 222, 86),
        centerTitle: true,
        title: Text(
          'Contact Us',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _nameController,
                  decoration: InputDecoration(labelText: 'Name'),
                  validator:
                      (value) =>
                          value == null || value.isEmpty
                              ? 'Please enter your name'
                              : null,
                ),
                SizedBox(height: 12),
                TextFormField(
                  controller: _emailController,
                  decoration: InputDecoration(labelText: 'Email'),
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your email';
                    }
                    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
                    if (!emailRegex.hasMatch(value)) {
                      return 'Enter a valid email';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 12),
                TextFormField(
                  controller: _phoneController,
                  decoration: InputDecoration(labelText: 'Phone Number'),
                  keyboardType: TextInputType.phone,
                  validator:
                      (value) =>
                          value == null || value.isEmpty
                              ? 'Please enter your phone number'
                              : null,
                ),
                SizedBox(height: 12),
                TextFormField(
                  controller: _cardController,
                  decoration: InputDecoration(labelText: 'Card Number'),
                  keyboardType: TextInputType.number,
                  validator:
                      (value) =>
                          value == null || value.isEmpty
                              ? 'Please enter your card number'
                              : null,
                ),
                SizedBox(height: 12),
                TextFormField(
                  controller: _facebookController,
                  decoration: InputDecoration(labelText: 'Facebook'),
                ),
                SizedBox(height: 12),
                TextFormField(
                  controller: _instagramController,
                  decoration: InputDecoration(labelText: 'Instagram'),
                ),
                SizedBox(height: 12),
                TextFormField(
                  controller: _messageController,
                  decoration: InputDecoration(labelText: 'Message'),
                  maxLines: 4,
                  validator:
                      (value) =>
                          value == null || value.isEmpty
                              ? 'Please enter a message'
                              : null,
                ),
                SizedBox(height: 24),
                ElevatedButton(onPressed: _submitForm, child: Text('Submit')),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

