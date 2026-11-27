import 'package:flutter/material.dart';
import 'common.dart';
import 'e05_page_ui.dart';

class E04PageUI extends StatelessWidget {
  const E04PageUI({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const AuthHeader(height: 240),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  const SizedBox(height: 24),
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Forgot your password?', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                  ),
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Enter email address', style: TextStyle(fontSize: 16)),
                  ),
                  const SizedBox(height: 12),
                  const AuthField(hint: ''),
                  const SizedBox(height: 24),
                  OrangeButton(
                    text: 'Send code',
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const E05PageUI()),
                    ),
                  ),
                  const SizedBox(height: 200),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Don't have an Account? "),
                      TextButton(
                        onPressed: () {},
                        child: const Text('Create Account', style: TextStyle(color: kOrange)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
