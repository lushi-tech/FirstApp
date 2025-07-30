import 'package:flutter/material.dart';

class PaymentForm extends StatefulWidget {
  final String courseName;
  final String coursePrice;

  const PaymentForm({
    required this.courseName,
    required this.coursePrice,
    super.key,
  });

  @override
  _PaymentFormState createState() => _PaymentFormState();
}

class _PaymentFormState extends State<PaymentForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _cardNumberController = TextEditingController();
  final _cvvController = TextEditingController();
  String? _selectedPaymentMethod;

  @override
  void dispose() {
    _emailController.dispose();
    _phoneController.dispose();
    _cardNumberController.dispose();
    _cvvController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Payment: ${widget.courseName}'),
        backgroundColor: Colors.lightGreen,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
              ),
              width: 400,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Center(
                    child: Text(
                      "Payment Details",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    "Course: ${widget.courseName}",
                    style: const TextStyle(fontSize: 18),
                  ),
                  Text(
                    "Price: \$${widget.coursePrice}",
                    style: const TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  const SizedBox(height: 20),
                  _buildTextField(
                    _emailController,
                    "Email",
                    TextInputType.emailAddress,
                  ),
                  _buildTextField(
                    _phoneController,
                    "Phone",
                    TextInputType.phone,
                  ),
                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: "Payment Method",
                      border: OutlineInputBorder(),
                    ),
                    value: _selectedPaymentMethod,
                    items: const [
                      DropdownMenuItem(
                        value: "creditCard",
                        child: Text("Credit Card"),
                      ),
                      DropdownMenuItem(
                        value: "debitCard",
                        child: Text("Debit Card"),
                      ),
                    ],
                    onChanged:
                        (value) =>
                            setState(() => _selectedPaymentMethod = value),
                    validator:
                        (value) => value == null ? "Select a method" : null,
                  ),
                  const SizedBox(height: 10),
                  _buildTextField(
                    _cardNumberController,
                    "Card Number",
                    TextInputType.number,
                  ),
                  _buildTextField(_cvvController, "CVV", TextInputType.number),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: _submitForm,
                    icon: const Icon(Icons.check_circle),
                    label: const Text("Submit Payment"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 118, 222, 86),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String label,
    TextInputType inputType,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        controller: controller,
        keyboardType: inputType,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(),
        ),
        validator:
            (value) => value == null || value.isEmpty ? "Required field" : null,
      ),
    );
  }

  void _submitForm() {
    if (_formKey.currentState?.validate() ?? false) {
      showDialog(
        context: context,
        builder:
            (_) => AlertDialog(
              title: const Text("Success"),
              content: const Text("Payment submitted successfully!"),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text("OK"),
                ),
              ],
            ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill out all fields correctly.")),
      );
    }
  }
}