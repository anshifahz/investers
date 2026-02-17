import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:investers/api/loginapi.dart';
import 'package:investers/LOG.dart';

class REG extends StatefulWidget {
  const REG({super.key});

  @override
  State<REG> createState() => _REGState();
}

class _REGState extends State<REG> {
  final Dio dio = Dio();
  final ImagePicker picker = ImagePicker();

  // Controllers
  final TextEditingController name = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController age = TextEditingController();
  final TextEditingController phone = TextEditingController();
  final TextEditingController location = TextEditingController();

  File? proofImage;

  // Pick image
  Future<void> pickImage() async {
    final XFile? picked =
        await picker.pickImage(source: ImageSource.gallery);

    if (picked != null) {
      setState(() {
        proofImage = File(picked.path);
      });
    }
  }

  Future<void> apiR() async {
    if (proofImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please upload proof image')),
      );
      return;
    }

    try {
      FormData formData = FormData.fromMap({
        'name': name.text,
        'Username': name.text,
        'Password': password.text,
        'age': age.text,
        'phone': phone.text,
        'place': location.text,
        'Proof': await MultipartFile.fromFile(
          proofImage!.path,
          filename: proofImage!.path.split('/').last,
        ),
      });

      final response = await dio.post(
        "$baseurl/invester",
        data: formData,
       
        );
      print(response.data);

      if (!mounted) return;

      if (response.statusCode == 200 || response.statusCode == 201) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Registration successful!')),
        );
        Navigator.push(context, MaterialPageRoute(builder: (context) =>LoginAll() ,));
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${response.statusCode}')),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  @override
  void dispose() {
    name.dispose();
    password.dispose();
    age.dispose();
    phone.dispose();
    location.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Register Now',
          style: TextStyle(color: Colors.white, fontSize: 24),
        ),
        backgroundColor: Colors.black,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1A237E), Color(0xFF0D47A1)],
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Card(
              elevation: 8,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.person_add_alt_1,
                        size: 60, color: Colors.blue),
                    const SizedBox(height: 20),

                    _buildTextFieldWithIcon(Icons.person, 'Full Name', name),
                    const SizedBox(height: 16),
                    _buildTextFieldWithIcon(
                        Icons.lock, 'Password', password,
                        isPassword: true),
                    const SizedBox(height: 16),
                    _buildTextFieldWithIcon(Icons.cake, 'Age', age),
                    const SizedBox(height: 16),
                    _buildTextFieldWithIcon(
                        Icons.phone, 'Phone Number', phone),
                    const SizedBox(height: 16),
                    _buildTextFieldWithIcon(
                        Icons.location_on, 'Location', location),
                    const SizedBox(height: 20),

                    // Image picker
                    GestureDetector(
                      onTap: pickImage,
                      child: Container(
                        height: 150,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey),
                        ),
                        child: proofImage == null
                            ? const Center(
                                child: Text('Upload Proof Image'),
                              )
                            : Image.file(proofImage!, fit: BoxFit.cover),
                      ),
                    ),

                    const SizedBox(height: 30),

                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        onPressed: apiR,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'CREATE ACCOUNT',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('Already have an account?'),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => LoginAll()),
                            );
                          },
                          child: const Text('Sign In'),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextFieldWithIcon(
    IconData icon,
    String label,
    TextEditingController controller, {
    bool isPassword = false,
  }) {
    return TextField(
      controller: controller,
      obscureText: isPassword,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.blue),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
