import 'package:flutter/material.dart';

import '../widgets/enquiry_form.dart';

class EnquiryScreen extends StatelessWidget {
  const EnquiryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Campus Enquiry')),
      body: const SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: EnquiryForm(),
        ),
      ),
    );
  }
}
