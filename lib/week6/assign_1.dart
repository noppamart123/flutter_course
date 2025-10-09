import 'package:flutter/material.dart';

const Color bgColor = Color(0xFF202020);
const Color primaryColor = Color(0xFFFFBD73);

class Assign1 extends StatelessWidget {
  const Assign1({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Stack(
          children: [
            // Top hero image
            SizedBox(
              height: size.height * 0.45,
              width: double.infinity,
              child: Image.asset(
                'asset/images/baking.jpg', // keep your path
                fit: BoxFit.cover,
              ),
            ),

            // Foreground content
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: size.height * 0.36),

                  // SIGN IN / SIGN UP
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'SIGN IN',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                        ),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: const Text(
                          'SIGN UP',
                          style: TextStyle(
                            color: primaryColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.8,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  Padding(
                    padding: const EdgeInsets.only(
                      top: 80,
                    ), // adjust value as needed
                    child: Column(
                      children: const [
                        _UnderlinedField(
                          hint: 'Email Address',
                          icon: Icons.alternate_email,
                        ),
                        SizedBox(height: 20),
                        _UnderlinedField(
                          hint: 'Password',
                          icon: Icons.lock_outline,
                          obscure: true,
                        ),
                      ],
                    ),
                  ),

                  const Spacer(),

                  // Bottom row: two circle tools + main action
                  Row(
                    children: [
                      _RoundTool(icon: Icons.home_filled),
                      const SizedBox(width: 16),
                      _RoundTool(icon: Icons.chat_bubble_outline),
                      const Spacer(),
                      FloatingActionButton(
                        onPressed: () {},
                        backgroundColor: primaryColor,
                        foregroundColor: bgColor,
                        child: const Icon(Icons.arrow_forward),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _UnderlinedField extends StatelessWidget {
  final String hint;
  final IconData icon;
  final bool obscure;
  const _UnderlinedField({
    required this.hint,
    required this.icon,
    this.obscure = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: obscure,
      style: const TextStyle(color: Colors.white),
      cursorColor: primaryColor,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: primaryColor, size: 22),
        hintText: hint,
        hintStyle: TextStyle(color: Colors.white.withOpacity(0.7)),
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Color(0xFF555555), width: 1.2),
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: primaryColor, width: 1.4),
        ),
      ),
    );
  }
}

class _RoundTool extends StatelessWidget {
  final IconData icon;
  const _RoundTool({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFF5C5C5C), width: 1.2),
      ),
      child: Icon(icon, color: const Color(0xFFBDBDBD), size: 22),
      alignment: Alignment.center,
    );
  }
}
