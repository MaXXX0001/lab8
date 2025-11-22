import 'package:flutter/material.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final loginOrEmailController = TextEditingController();

  @override
  void dispose() {
    loginOrEmailController.dispose();
    super.dispose();
  }

  void _showDialog(String msg) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Message'),
        content: Text(msg),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _tryReset() {
    if (_formKey.currentState!.validate()) {
      _showDialog('Reset email sent (заглушка)');
    }
  }

  bool _looksLikeEmail(String s) {
    return s.contains('@') && s.contains('.');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reset password')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text('Login or email'),
                TextFormField(
                  controller: loginOrEmailController,
                  decoration:
                  const InputDecoration(hintText: 'Enter login or email'),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Field is required';
                    }
                    if (_looksLikeEmail(value) &&
                        !RegExp(
                            r'^[^@]+@[^@]+\.[^@]+')
                            .hasMatch(value)) {
                      return 'Invalid email format';
                    }
                    // Можна додати перевірку формату логіну (за потреби)
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: _tryReset,
                  child: const Text('Reset password'),
                ),
                const SizedBox(height: 8),
                OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Back'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
