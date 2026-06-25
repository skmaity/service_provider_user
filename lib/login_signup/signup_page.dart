import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:urbanclap/services/auth_service.dart';
import 'package:urbanclap/theme.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formKey = GlobalKey<FormState>();

   final TextEditingController _email = TextEditingController();
   final TextEditingController _password = TextEditingController();
   final TextEditingController _confirmPassword = TextEditingController();

  late AuthService _authService;
  @override
  void initState() {
    _authService = AuthService();
    super.initState();
  }

  @override
  void dispose() {
    _email.clear();
    _password.clear();
    _confirmPassword.clear();
    super.dispose();
  }
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 80),
                // Logo or App Name
                Row(
                  children: [
                    // SizedBox(width: 20,),
                    FlutterLogo(
                      textColor: Colors.amber,
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Text(
                      'My app',
                    )
                  ],
                ),
                SizedBox(height: 30),
                // Sign Up Text
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'SIGN UP',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    Text(
                      'Sign UP with valid credentials',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 40),
                // Email Field
                TextFormField(
                  controller: _email,
                  decoration: InputDecoration(
                    labelText: 'Enter Email',
                    labelStyle: TextStyle(color: Colors.grey),
                    prefixIcon: Icon(Icons.email, color: Colors.grey),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(color: Colors.grey.shade800),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                // Password Field
                TextFormField(
                  controller: _password,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: 'Enter Password',
                    labelStyle: TextStyle(color: Colors.grey),
                    prefixIcon: Icon(Icons.lock, color: Colors.grey),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(color: Colors.grey.shade800),
                    ),
                  ),
                ),
                 SizedBox(height: 20),
                // Password Field
                TextFormField(
                  obscureText: true,
                  controller: _confirmPassword,
                  decoration: InputDecoration(
                    labelText: 'Confirm Password',
                    labelStyle: TextStyle(color: Colors.grey),
                    prefixIcon: Icon(Icons.lock, color: Colors.grey),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(color: Colors.grey.shade800),
                    ),
                  ),
                ),
               
                SizedBox(height: 60),
                // Login Button
              SizedBox(
  width: double.infinity,
  child: ElevatedButton(
    onPressed: _isLoading
        ? null  // Disable button while loading
        : () async {
            if (_formKey.currentState!.validate()) {
              setState(() {
                _isLoading = true;  // Start loading
              });
              try {
                await _authService.signUpWithEmail(_email.text, _password.text);
                Get.snackbar(
                  'Success',
                  'Account created successfully',
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: Colors.green,
                  colorText: Colors.white,
                );
                Future.delayed(Duration(seconds: 1), () {
                  Navigator.pop(context);
                });
              } catch (e) {
                Get.snackbar(
                  'Sign Up Failed',
                  e.toString(),
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: Colors.redAccent,
                  colorText: Colors.white,
                );
              } finally {
                setState(() {
                  _isLoading = false;  // Stop loading regardless of success or failure
                });
              }
            }
          },
    style: ElevatedButton.styleFrom(
      backgroundColor: MyTheme.logoColorTheme,
      padding: EdgeInsets.symmetric(vertical: 15),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
    ),
    child: _isLoading
        ? SizedBox(
            height: 20,
            width: 20,
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              strokeWidth: 2,
            ),
          )
        : Text(
            'Sign Up',
            style: TextStyle(
              fontSize: 18,
              color: Colors.white,
            ),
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