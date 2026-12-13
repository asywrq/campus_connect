import 'package:flutter/material.dart';

class EnquiryForm extends StatefulWidget {
  const EnquiryForm({super.key});

  @override
  State<EnquiryForm> createState() => _EnquiryFormState();
}

class _EnquiryFormState extends State<EnquiryForm> {
  final _formKey = GlobalKey<FormState>();
  final _messageFocus = FocusNode();

  bool _isSubmitting = false;
  String _name = '';
  String _email = '';
  String _subject = '';
  String _message = '';

  @override
  void dispose() {
    _messageFocus.dispose();
    super.dispose();
  }

  String? _validateEmail(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) return 'Enter your email address';
    final at = email.indexOf('@');
    if (at <= 0 || at == email.length - 1) {
      return 'Enter a valid email address';
    }
    return null;
  }

  Future<void> _submitEnquiry() async {
    final form = _formKey.currentState;
    if (form == null || _isSubmitting) return;
    if (!form.validate()) return;

    form.save();
    FocusScope.of(context).unfocus();
    setState(() => _isSubmitting = true);

    try {
      await Future<void>.delayed(const Duration(seconds: 2));
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Enquiry prepared: $_subject')));
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not prepare enquiry')),
      );
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            decoration: const InputDecoration(
              labelText: 'Your name',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.person_outline),
            ),
            textInputAction: TextInputAction.next,
            validator: (value) =>
                (value?.trim().isEmpty ?? true) ? 'Enter your name' : null,
            onSaved: (value) => _name = value!.trim(),
          ),
          const SizedBox(height: 12),
          TextFormField(
            decoration: const InputDecoration(
              labelText: 'Email address',
              hintText: 'name@example.com',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.email_outlined),
            ),
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            autocorrect: false,
            validator: _validateEmail,
            onFieldSubmitted: (_) => FocusScope.of(context).nextFocus(),
            onSaved: (value) => _email = value!.trim(),
          ),
          const SizedBox(height: 12),
          TextFormField(
            decoration: const InputDecoration(
              labelText: 'Subject',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.subject),
            ),
            textInputAction: TextInputAction.next,
            validator: (value) {
              final text = value?.trim() ?? '';
              if (text.isEmpty) return 'Enter a subject';
              if (text.length < 5) return 'Use at least 5 characters';
              return null;
            },
            onFieldSubmitted: (_) => _messageFocus.requestFocus(),
            onSaved: (value) => _subject = value!.trim(),
          ),
          const SizedBox(height: 12),
          TextFormField(
            focusNode: _messageFocus,
            decoration: const InputDecoration(
              labelText: 'Your enquiry',
              helperText: 'Describe your campus information question',
              border: OutlineInputBorder(),
              alignLabelWithHint: true,
            ),
            minLines: 3,
            maxLines: 4,
            textInputAction: TextInputAction.done,
            validator: (value) =>
                (value?.trim().isEmpty ?? true) ? 'Enter your enquiry' : null,
            onSaved: (value) => _message = value!.trim(),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: _isSubmitting ? null : _submitEnquiry,
            child: Text(_isSubmitting ? 'Preparing...' : 'Submit enquiry'),
          ),
        ],
      ),
    );
  }
}
