import 'package:flutter/material.dart';
import 'package:dio/dio.dart';


const String baseurl = "https://yourapi.com/api";


class LoginAll extends StatelessWidget {
  const LoginAll({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: const Center(child: Text("Login Screen")),
    );
  }
}

class Invs extends StatefulWidget {
  const Invs({super.key});

  @override
  State<Invs> createState() => _InvsState();
}

class _InvsState extends State<Invs> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  final Dio _dio = Dio();

  final TextEditingController nameCtrl = TextEditingController();
  final TextEditingController passCtrl = TextEditingController();
  final TextEditingController ageCtrl = TextEditingController();
  final TextEditingController phoneCtrl = TextEditingController();
  final TextEditingController locationCtrl = TextEditingController();

  bool _isPasswordVisible = false;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _animation =
        CurvedAnimation(parent: _controller, curve: Curves.fastOutSlowIn);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    nameCtrl.dispose();
    passCtrl.dispose();
    ageCtrl.dispose();
    phoneCtrl.dispose();
    locationCtrl.dispose();
    super.dispose();
  }

  // ================= REGISTER API =================
  Future<void> registerUser() async {
    if (nameCtrl.text.isEmpty ||
        passCtrl.text.isEmpty ||
        ageCtrl.text.isEmpty ||
        phoneCtrl.text.isEmpty ||
        locationCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all fields')),
      );
      return;
    }

    setState(() => _loading = true);

    try {
      final response = await _dio.post(
        '$baseurl/register',
        data: {
          "name": nameCtrl.text,
          "password": passCtrl.text,
          "age": int.tryParse(ageCtrl.text) ?? 0, // parse age safely
          "phone": phoneCtrl.text,
          "location": locationCtrl.text,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Registration Successful')),
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const LoginAll()),
        );
      }
    } on DioException catch (e) { // use DioError if on v4
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            e.response?.data['message'] ?? 'Registration Failed',
          ),
        ),
      );
    } finally {
      setState(() => _loading = false);
    }
  }
  // ===============================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // BACKGROUND
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
              ),
            ),
          ),

          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: ScaleTransition(
                  scale: _animation,
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                    elevation: 20,
                    child: Padding(
                      padding: const EdgeInsets.all(28),
                      child: Column(
                        children: [
                          _buildTextField(
                            nameCtrl,
                            'Full Name',
                            Icons.person_outline,
                          ),
                          const SizedBox(height: 20),

                          _buildPasswordField(
                            passCtrl,
                            'Password',
                            Icons.lock_outline,
                          ),
                          const SizedBox(height: 20),

                          _buildTextField(
                            ageCtrl,
                            'Age',
                            Icons.calendar_today,
                            type: TextInputType.number,
                          ),
                          const SizedBox(height: 20),

                          _buildTextField(
                            phoneCtrl,
                            'Phone Number',
                            Icons.phone_iphone,
                            type: TextInputType.phone,
                          ),
                          const SizedBox(height: 20),

                          _buildTextField(
                            locationCtrl,
                            'Location',
                            Icons.location_on_outlined,
                          ),
                          const SizedBox(height: 30),

                          // REGISTER BUTTON
                          SizedBox(
                            width: double.infinity,
                            height: 55,
                            child: ElevatedButton(
                              onPressed: _loading ? null : registerUser,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                              ),
                              child: _loading
                                  ? const CircularProgressIndicator(
                                      color: Colors.white,
                                    )
                                  : const Text(
                                      'REGISTER NOW',
                                      style: TextStyle(fontSize: 18),
                                    ),
                            ),
                          ),

                          const SizedBox(height: 20),

                          // SIGN IN
                          InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const LoginAll(),
                                ),
                              );
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: const [
                                Icon(Icons.login, color: Colors.blue),
                                SizedBox(width: 10),
                                Text(
                                  'SIGN IN',
                                  style: TextStyle(
                                    color: Colors.blue,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ================= WIDGETS =================
  Widget _buildTextField(
    TextEditingController controller,
    String label,
    IconData icon, {
    TextInputType type = TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      keyboardType: type,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  Widget _buildPasswordField(
    TextEditingController controller,
    String label,
    IconData icon,
  ) {
    return TextField(
      controller: controller,
      obscureText: !_isPasswordVisible,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        suffixIcon: IconButton(
          icon: Icon(
            _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
          ),
          onPressed: () {
            setState(() {
              _isPasswordVisible = !_isPasswordVisible;
            });
          },
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
