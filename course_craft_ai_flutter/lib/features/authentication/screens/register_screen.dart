
import 'package:course_craft_ai_flutter/features/home/screens/home_screen.dart';
import 'package:course_craft_ai_flutter/features/profile/screens/add_details_screen.dart';
import 'package:course_craft_ai_flutter/features/settings/screens/url_setting_screen.dart';
import 'package:flutter/material.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../../../main.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              width: 500,
              height: 700,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: const [BoxShadow(color: Colors.blue, blurRadius: 5)],
                  color: Colors.lightBlue[200]),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Spacer(),
                    const Text('Register or Login',
                        textAlign: TextAlign.center,
                        style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 50)),
                    const Spacer(),
                    const Text(
                      'Enter your credentials to Log in or Register',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                    ),
                    const Spacer(),
                    TextFormField(
                      controller: _emailController,
                      decoration: const InputDecoration(
                        labelStyle:
                        TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                        labelText: 'Email',
                      ),
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _passwordController,
                      decoration: const InputDecoration(
                        labelStyle:
                        TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                        labelText: 'Password',
                      ),
                      obscureText: true,
                    ),
                    const SizedBox(height: 24),
                    const Spacer(),
                    ElevatedButton(
                      style: ButtonStyle(
                          minimumSize:
                          WidgetStateProperty.all(const Size(400, 50)),
                          backgroundColor:
                          WidgetStateProperty.all(Colors.blue[400]),
                          elevation: WidgetStateProperty.all(5),
                          shape: WidgetStateProperty.all(RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20)))),
                      onPressed: _signInOrRegister,
                      child: const Text(
                        'Register/Login ->',
                        style: TextStyle(
                            fontSize: 30, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      icon: const Icon(Icons.settings),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const ServerUrlScreen(),),
                        );
                      },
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

  bool _validateInputs() {
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    final emailRegex = RegExp(
      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
    );

    if (email.isEmpty) {
      _showError('Email cannot be empty');
      return false;
    }

    if (!emailRegex.hasMatch(email)) {
      _showError('Please enter a valid email address');
      return false;
    }

    if (password.isEmpty) {
      _showError('Password cannot be empty');
      return false;
    }

    if (password.length < 8) {
      _showError('Password must be at least 8 characters');
      return false;
    }

    return true;
  }


  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }


  void _signInOrRegister() async {
    if (!_validateInputs()) return;

    final email = _emailController.text.trim();
    final password = _passwordController.text;

    try {
      final userId = await client.register.loginOrRegister(email, password);

      final profile = await client.profile.getProfile(userId);

      if (profile != null) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => HomeScreen(userId: userId),
          ),
        );
      } else {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => AddDetailsScreen(userId: userId),
          ),
        );
      }
    } catch (e) {
      _showError('Error: $e');
    }
  }

}
