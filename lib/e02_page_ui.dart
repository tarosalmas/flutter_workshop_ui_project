import 'package:flutter/material.dart';
import 'common.dart';
import 'e03_page_ui.dart';
import 'e04_page_ui.dart';

class E02PageUI extends StatelessWidget {
  const E02PageUI({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const AuthHeader(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  const SizedBox(height: 16),
                  const Text('Welcome back', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
                  const Text('Login to your account', style: TextStyle(fontSize: 20)),
                  const SizedBox(height: 24),
                  const AuthField(hint: 'Enter email or phone'),
                  const SizedBox(height: 16),
                  const AuthField(hint: 'Password', isPassword: true),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const E04PageUI()),
                      ),
                      child: const Text('Forgot Password ?', style: TextStyle(color: kOrange)),
                    ),
                  ),
                  const SizedBox(height: 8),
                  OrangeButton(
                    text: 'Log In',
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Login (demo)')),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const OrDivider(),
                  const SizedBox(height: 16),
                  const SocialRow(),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Don't have an Account? "),
                      TextButton(
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const E03PageUI()),
                        ),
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
