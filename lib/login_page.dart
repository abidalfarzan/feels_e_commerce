// Import library material design Flutter dan halaman home
import 'package:e_commerce/main.dart';
import 'package:flutter/material.dart';
// import 'package:e_commerce/home_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

// LoginPage adalah StatefulWidget karena membutuhkan state management
// untuk form input dan toggle visibility password
class LoginPage extends StatefulWidget {
  const LoginPage({super.key}); // Constructor dengan key opsional

  @override
  State<LoginPage> createState() => _LoginPageState(); // Membuat state terkait
}

// Kelas state untuk LoginPage
class _LoginPageState extends State<LoginPage> {
  // GlobalKey untuk mengidentifikasi dan memvalidasi form
  final _formKey = GlobalKey<FormState>();

  // Controller untuk mengelola input text field
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  // State untuk toggle visibility password
  bool _isObscure = true;

  // Method dispose untuk membersihkan controller ketika widget dihapus
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _saveEmailLocally(String email) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_email', email);
  }

  void _handleLogin () async {
    if (_formKey.currentState!.validate()) {
      await _saveEmailLocally(_emailController.text.trim());
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const MainPage(),
        ),
      );
    }
  }

  // Build method - tempat mendefinisikan UI
  @override
  Widget build(BuildContext context) {
    // Scaffold adalah struktur dasar material design
    return Scaffold(
      // Scaffold tidak memiliki AppBar karena ingin tampilan fullscreen
      body: Container(
        color: Colors.white,
        // Background gradient
        // decoration: const BoxDecoration(
        //   gradient: LinearGradient(
        //     begin: Alignment.topCenter,
        //     end: Alignment.bottomCenter,
        //     colors: [Color.fromARGB(255, 17, 203, 33), Color.fromARGB(255, 177, 252, 37)],
        //   ),
        // ),
        child: Center(
          child: SingleChildScrollView(
            // SingleChildScrollView agar konten bisa discroll jika keyboard muncul
            padding: const EdgeInsets.all(24.0), // Padding di semua sisi
            child: Column(
              mainAxisAlignment:
                  MainAxisAlignment.center, // Posisi vertikal tengah
              children: [
                // Hero widget untuk animasi transisi halaman
                const Hero(
                  tag: 'logo',
                  child: Image(
                    image: AssetImage('assets/images/logo.png'),
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(
                  height: 30
                  ),
                // Judul Welcome
                const Text(
                  'Welcome Back, Buddy!',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                // const SizedBox(height: 10),
                // Subjudul
                const Text(
                  'Please sign in to continue.',
                  style: TextStyle(fontSize: 16, color: Colors.black),
                ),
                const SizedBox(height: 30), // Spacer
                // Card untuk form login
                Card(
                  elevation: 8, // Shadow
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12), // Border radius
                    side: BorderSide(
                      color: Colors.black, // Border warna
                      width: 1, // Border lebar
                    )
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Form(
                      key: _formKey, // Key untuk form validation
                      child: Column(
                        children: [
                          // Field email
                          TextFormField(
                            controller: _emailController,
                            decoration: InputDecoration(
                              labelText: 'Email',
                              prefixIcon: const Icon(Icons.email), // Icon email
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            keyboardType: TextInputType.emailAddress,
                            validator: (value) {
                              // Validasi input email
                              if (value == null || value.isEmpty) {
                                return 'Please enter your email';
                              }
                              if (!value.contains('@')) {
                                return 'Please enter a valid email';
                              }
                              return null; // Return null jika valid
                            },
                          ),
                          const SizedBox(height: 16), // Spacer
                          // Field password
                          TextFormField(
                            controller: _passwordController,
                            decoration: InputDecoration(
                              labelText: 'Password',
                              prefixIcon: const Icon(Icons.lock), // Icon gembok
                              suffixIcon: IconButton(
                                icon: Icon(
                                  // Toggle icon visibility
                                  _isObscure
                                      ? Icons.visibility
                                      : Icons.visibility_off,
                                ),
                                onPressed: () {
                                  setState(() {
                                    _isObscure = !_isObscure; // Toggle state
                                  });
                                },
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            obscureText: _isObscure, // Toggle visibility text
                            validator: (value) {
                              // Validasi password
                              if (value == null || value.isEmpty) {
                                return 'Please enter your password';
                              }
                              if (value.length < 6) {
                                return 'Password must be at least 6 characters';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 24), // Spacer
                          // Tombol login
                          SizedBox(
                            width: double.infinity, // Lebar penuh
                            height: 50,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                backgroundColor: Colors.black,
                              ),
                              onPressed: _handleLogin,
                              child: const Text(
                                'Login',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            )
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10), // Spacer
                // Tombol sign up
                TextButton(
                  onPressed: () {
                    // Arahkan ke halaman sign up (nanti)
                  },
                  child: RichText(
                    text: TextSpan(
                      text: "Don't have an account? ",
                      style: const TextStyle(color: Colors.black),
                      children: [
                        TextSpan(
                          text: 'Sign up',
                          style: const TextStyle(
                            color: Colors.black,
                            // decoration: TextDecoration.underline,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}