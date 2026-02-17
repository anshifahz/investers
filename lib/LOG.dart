import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:investers/api/loginapi.dart';
import 'package:investers/enterpreviours app/home.dart';
import 'package:investers/investerHOME.dart';
import 'package:investers/investorsREG.dart';

class LoginAll extends StatefulWidget {
  const LoginAll({super.key});

  @override
  State<LoginAll> createState() => _LoginAllState();
}

class _LoginAllState extends State<LoginAll>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isPasswordVisible = false;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 2));
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
  

  /// 🔐 LOGIN FUNCTION
 Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final api = LoginApi();
      final result = await api.login(
        username: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );
      

      if (!mounted) return;

    if (result == null || result["success"] != true) {
        _showError(result?["message"] ?? "Invalid username or password");
        return;
      }
       final String role = result["role"] ?? "";

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => role == "ADMIN" ? Hm() : const Home(),
        ),
      );
    } catch (e) {
      _showError("Something went wrong. Please try again.");
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(
        animation: _animation,
        builder: (context, child) {
          return Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color.lerp(
                      Colors.blue.shade900,
                      Colors.purple.shade900,
                      _animation.value)!,
                  Color.lerp(
                      Colors.purple.shade800,
                      Colors.indigo.shade900,
                      _animation.value)!,
                ],
              ),
            ),
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      FadeTransition(
                        opacity: _animation,
                        child: Transform.translate(
                          offset:
                              Offset(0, 50 * (1 - _animation.value)),
                          child: const Icon(Icons.lock_person,
                              size: 80, color: Colors.white),
                        ),
                      ),
                      const SizedBox(height: 30),
                      const Text(
                        'Welcome Back',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Sign in to continue',
                        style:
                            TextStyle(color: Colors.white70, fontSize: 16),
                      ),
                      const SizedBox(height: 40),

                      /// USERNAME
                      _buildTextField(
                        controller: _emailController,
                        label: 'Username',
                        icon: Icons.person_outline,
                        validator: (v) =>
                            v!.isEmpty ? 'Enter username' : null,
                      ),
                      const SizedBox(height: 20),

                      /// PASSWORD
                      _buildPasswordField(),
                      const SizedBox(height: 30),

                      /// LOGIN BUTTON
                      ElevatedButton(
                        onPressed: _isLoading ? null : _login,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.blue.shade900,
                          minimumSize:
                              const Size(double.infinity, 56),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        child: _isLoading
                            ? const CircularProgressIndicator()
                            : const Text(
                                'SIGN IN',
                                style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold),
                              ),
                      ),
                      const SizedBox(height: 20),

                      /// SIGN UP
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text("Don't have an account? ",
                              style:
                                  TextStyle(color: Colors.white70)),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => REG()),
                              );
                            },
                            child: const Text(
                              'Sign Up',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  /// TEXT FIELD
  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      validator: validator,
      style: const TextStyle(color: Colors.white),
      decoration: _inputDecoration(label, icon),
    );
  }

  /// PASSWORD FIELD
  Widget _buildPasswordField() {
    return TextFormField(
      controller: _passwordController,
      obscureText: !_isPasswordVisible,
      validator: (v) =>
          v!.length < 6 ? 'Password too short' : null,
      style: const TextStyle(color: Colors.white),
      decoration: _inputDecoration(
        'Password',
        Icons.lock_outline,
        suffix: IconButton(
          icon: Icon(
            _isPasswordVisible
                ? Icons.visibility
                : Icons.visibility_off,
            color: Colors.white70,
          ),
          onPressed: () =>
              setState(() => _isPasswordVisible = !_isPasswordVisible),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(
    String label,
    IconData icon, {
    Widget? suffix,
  }) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: Colors.white70),
      prefixIcon: Icon(icon, color: Colors.white70),
      suffixIcon: suffix,
      filled: true,
      fillColor: Colors.white.withOpacity(0.1),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
      ),
    );
  }
  
  void _showError(String s) {}
}
