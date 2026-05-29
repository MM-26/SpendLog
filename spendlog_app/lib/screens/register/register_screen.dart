import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/auth_provider.dart';

import '../../providers/archive_provider.dart';

import '../../providers/expense_provider.dart';

/// Register screen UI.
class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _usernameController = TextEditingController();

  final TextEditingController _passwordController = TextEditingController();

  final TextEditingController _confirmPasswordController =
      TextEditingController();

  bool _isLoading = false;

  @override
  void dispose() {
    _usernameController.dispose();

    _passwordController.dispose();

    _confirmPasswordController.dispose();

    super.dispose();
  }

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      await ref
          .read(authRepositoryProvider)
          .register(
            username: _usernameController.text.trim(),

            password: _passwordController.text,
          );

      ref.read(authStateProvider.notifier).state = true;

      ref.invalidate(expensesThisMonthProvider);

      ref.invalidate(monthTotalProvider);

      ref.invalidate(allArchivesProvider);

      ref.invalidate(currentUserProvider);

      if (!mounted) {
        return;
      }

      Navigator.pushReplacementNamed(context, '/home');
    } catch (_) {
      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Registration failed.')));
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Widget _buildDotPattern() {
    return Opacity(
      opacity: 0.08,

      child: Column(
        children: List.generate(
          8,
          (row) => Padding(
            padding: const EdgeInsets.only(bottom: 12),

            child: Row(
              children: List.generate(
                8,
                (col) => Container(
                  margin: const EdgeInsets.only(right: 12),

                  width: 5,

                  height: 5,

                  decoration: const BoxDecoration(
                    color: Colors.white,

                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),

      body: Stack(
        children: [
          Positioned(
            top: -180,
            right: -120,

            child: Container(
              width: 420,

              height: 420,

              decoration: BoxDecoration(
                shape: BoxShape.circle,

                color: const Color(0xFF7B61FF).withValues(alpha: 0.08),
              ),
            ),
          ),

          Positioned(
            bottom: -140,
            left: -100,

            child: Container(
              width: 300,

              height: 300,

              decoration: BoxDecoration(
                shape: BoxShape.circle,

                color: const Color(0xFF7B61FF).withValues(alpha: 0.05),
              ),
            ),
          ),

          Row(
            children: [
              Expanded(
                flex: 5,

                child: Container(
                  padding: const EdgeInsets.all(70),

                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF6C63FF), Color(0xFF9B7BFF)],

                      begin: Alignment.topLeft,

                      end: Alignment.bottomRight,
                    ),
                  ),

                  child: Stack(
                    children: [
                      Positioned(top: 40, left: 0, child: _buildDotPattern()),

                      Positioned(
                        bottom: 80,
                        right: 40,

                        child: Opacity(
                          opacity: 0.08,

                          child: Icon(
                            Icons.savings_rounded,

                            size: 260,

                            color: Colors.white,
                          ),
                        ),
                      ),

                      Positioned(
                        top: 120,
                        right: 80,

                        child: Opacity(
                          opacity: 0.12,

                          child: Container(
                            width: 90,

                            height: 90,

                            decoration: BoxDecoration(
                              shape: BoxShape.circle,

                              border: Border.all(color: Colors.white, width: 2),
                            ),
                          ),
                        ),
                      ),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        mainAxisAlignment: MainAxisAlignment.center,

                        children: const [
                          Text(
                            'Join SpendLog',

                            style: TextStyle(
                              color: Colors.white,

                              fontSize: 58,

                              fontWeight: FontWeight.bold,

                              height: 1,
                            ),
                          ),

                          SizedBox(height: 24),

                          SizedBox(
                            width: 480,

                            child: Text(
                              'Create your account and manage your finances with a modern desktop experience.',

                              style: TextStyle(
                                color: Colors.white70,

                                fontSize: 20,

                                height: 1.7,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              Expanded(
                flex: 4,

                child: Center(
                  child: SingleChildScrollView(
                    child: Container(
                      constraints: const BoxConstraints(maxWidth: 430),

                      margin: const EdgeInsets.all(40),

                      padding: const EdgeInsets.all(42),

                      decoration: BoxDecoration(
                        color: Colors.white,

                        borderRadius: BorderRadius.circular(32),

                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.06),

                            blurRadius: 40,

                            offset: const Offset(0, 20),
                          ),
                        ],
                      ),

                      child: Form(
                        key: _formKey,

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            const Text(
                              'Create Account',

                              style: TextStyle(
                                fontSize: 34,

                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 10),

                            const Text(
                              'Register to start managing your expenses.',

                              style: TextStyle(
                                color: Colors.black54,

                                fontSize: 15,

                                height: 1.6,
                              ),
                            ),

                            const SizedBox(height: 38),

                            TextFormField(
                              controller: _usernameController,

                              decoration: InputDecoration(
                                labelText: 'Username',

                                filled: true,

                                fillColor: const Color(0xFFF7F8FC),

                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 20,

                                  vertical: 20,
                                ),

                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(18),

                                  borderSide: BorderSide.none,
                                ),
                              ),

                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'Enter username';
                                }

                                return null;
                              },
                            ),

                            const SizedBox(height: 20),

                            TextFormField(
                              controller: _passwordController,

                              obscureText: true,

                              decoration: InputDecoration(
                                labelText: 'Password',

                                filled: true,

                                fillColor: const Color(0xFFF7F8FC),

                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 20,

                                  vertical: 20,
                                ),

                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(18),

                                  borderSide: BorderSide.none,
                                ),
                              ),

                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Enter password';
                                }

                                return null;
                              },
                            ),

                            const SizedBox(height: 20),

                            TextFormField(
                              controller: _confirmPasswordController,

                              obscureText: true,

                              decoration: InputDecoration(
                                labelText: 'Confirm Password',

                                filled: true,

                                fillColor: const Color(0xFFF7F8FC),

                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 20,

                                  vertical: 20,
                                ),

                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(18),

                                  borderSide: BorderSide.none,
                                ),
                              ),

                              validator: (value) {
                                if (value != _passwordController.text) {
                                  return 'Passwords do not match';
                                }

                                return null;
                              },
                            ),

                            const SizedBox(height: 34),

                            SizedBox(
                              width: double.infinity,

                              height: 58,

                              child: ElevatedButton(
                                onPressed: _isLoading ? null : _register,

                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF6C63FF),

                                  elevation: 0,

                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                ),

                                child: _isLoading
                                    ? const SizedBox(
                                        width: 24,

                                        height: 24,

                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,

                                          color: Colors.white,
                                        ),
                                      )
                                    : const Text(
                                        'Register',

                                        style: TextStyle(
                                          fontSize: 16,

                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                              ),
                            ),

                            const SizedBox(height: 22),

                            Center(
                              child: TextButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },

                                child: const Text('Already have an account?'),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
