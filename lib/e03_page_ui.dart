import 'package:flutter/material.dart';
import 'common.dart';

class E03PageUI extends StatelessWidget {
  const E03PageUI({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const AuthHeader(height: 200),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  const SizedBox(height: 8),
                  const Text('Register', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
                  const Text('Create your new account', style: TextStyle(fontSize: 20)),
                  const SizedBox(height: 20),
                  const AuthField(hint: 'Name'),
                  const SizedBox(height: 12),
                  const AuthField(hint: 'E-mail'),
                  const SizedBox(height: 12),
                  const AuthField(hint: 'Phone'),
                  const SizedBox(height: 12),
                  const AuthField(hint: 'Password', isPassword: true),
                  const SizedBox(height: 16),
                  Text.rich(
                    TextSpan(
                      style: const TextStyle(fontSize: 13, color: Colors.black87),
                      children: [
                        const TextSpan(text: 'By signing up you agree to our '),
                        TextSpan(
                          text: 'Terms & Conditions',
                          style: const TextStyle(color: kOrange, decoration: TextDecoration.underline),
                        ),
                        const TextSpan(text: ' and '),
                        TextSpan(
                          text: 'Privacy Policy',
                          style: const TextStyle(color: kOrange, decoration: TextDecoration.underline),
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  OrangeButton(
                    text: 'Sign Up',
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Sign up (demo)')),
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
                      const Text('Already have an Account? '),
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Log in', style: TextStyle(color: kOrange)),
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
