import 'package:flutter/material.dart';
import 'common.dart';
import 'e02_page_ui.dart';

class E06PageUI extends StatelessWidget {
  const E06PageUI({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const AuthHeader(height: 260),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  const SizedBox(height: 24),
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Create New Password', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                  ),
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Enter new password', style: TextStyle(fontSize: 20)),
                  ),
                  const SizedBox(height: 16),
                  const AuthField(hint: 'Enter New password', isPassword: true),
                  const SizedBox(height: 16),
                  const AuthField(hint: 'Confirm password', isPassword: true),
                  const SizedBox(height: 24),
                  OrangeButton(
                    text: 'Submit',
                    onPressed: () => Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => const E02PageUI()),
                      (route) => route.isFirst,
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
