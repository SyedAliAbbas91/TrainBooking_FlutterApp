import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'dart:async';
import 'home_screen.dart';
import 'forgot_password.dart';

void main() {
  runApp(const TrainBookingApp());
}

class TrainBookingApp extends StatelessWidget {
  const TrainBookingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(primarySwatch: Colors.teal),

      home: const FirstSplashScreen(),
    );
  }
}

// --- Common Widgets & Colors ---

Color primaryTeal = const Color(0xFF005D67);

InputDecoration customInputDecoration(String label, IconData icon) {
  return InputDecoration(
    labelText: label,

    prefixIcon: Icon(icon, color: primaryTeal, size: 20),

    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),

    contentPadding: const EdgeInsets.symmetric(vertical: 15),
  );
}

// ---------------------------------------------------------

// Screen 1: The Clean Entry (Splash 1)

// ---------------------------------------------------------

class FirstSplashScreen extends StatefulWidget {
  const FirstSplashScreen({super.key});

  @override
  State<FirstSplashScreen> createState() => _FirstSplashScreenState();
}

class _FirstSplashScreenState extends State<FirstSplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoadingIntroScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                Text(
                  "T",

                  style: TextStyle(
                    fontSize: 60,

                    fontWeight: FontWeight.bold,

                    color: Colors.orange[800],
                  ),
                ),

                Text(
                  "icket",

                  style: TextStyle(
                    fontSize: 60,

                    fontWeight: FontWeight.bold,

                    color: primaryTeal,
                  ),
                ),
              ],
            ),

            const Text(
              "Book your Smart Ticket",

              style: TextStyle(color: Colors.grey, letterSpacing: 1.2),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------

// Screen 2: The Loading (Splash 2)

// ---------------------------------------------------------

class LoadingIntroScreen extends StatefulWidget {
  const LoadingIntroScreen({super.key});

  @override
  State<LoadingIntroScreen> createState() => _LoadingIntroScreenState();
}

class _LoadingIntroScreenState extends State<LoadingIntroScreen> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,

        MaterialPageRoute(builder: (context) => const SignupScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Padding(
        padding: const EdgeInsets.all(30.0),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            CircleAvatar(
              radius: 50,

              backgroundColor: const Color(0xFFF2F2F2),

              child: Icon(Icons.train_rounded, size: 60, color: primaryTeal),
            ),

            const SizedBox(height: 20),

            Text(
              "Book Your Smart\nTicket Bold & Easy",

              textAlign: TextAlign.center,

              style: TextStyle(
                fontSize: 24,

                fontWeight: FontWeight.bold,

                color: primaryTeal,
              ),
            ),

            const SizedBox(height: 40),

            LinearProgressIndicator(
              color: primaryTeal,

              backgroundColor: const Color(0xFFE0E0E0),
            ),

            const SizedBox(height: 10),

            const Text(
              "Loading your journey...",

              style: TextStyle(color: Colors.black),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------

// LOGIN SCREEN (Updated with Logo)

// ---------------------------------------------------------

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _loginKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  @override
  void dispose() {
    _emailController.dispose();
    // _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SingleChildScrollView(
        child: Form(
          key: _loginKey,

          child: Column(
            children: [
              Container(
                height: 220, // Increased height for logo

                width: double.infinity,

                decoration: BoxDecoration(
                  color: primaryTeal,

                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(30),

                    bottomRight: Radius.circular(30),
                  ),
                ),

                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),

                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,

                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Icon(
                        Icons.train_rounded,
                        color: Color.fromARGB(255, 236, 232, 228),
                        size: 50,
                      ),

                      SizedBox(height: 15),

                      Text(
                        "Welcome Traveller",

                        style: TextStyle(
                          color: Colors.white,

                          fontSize: 28,

                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        "Ready to dive in? Log in here",

                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(25.0),

                child: Column(
                  children: [
                    TextFormField(
                      controller: _emailController,
                      decoration: customInputDecoration(
                        "Email Address",

                        Icons.email_outlined,
                      ),

                      validator: (value) =>
                          value!.isEmpty ? "Enter your email" : null,
                    ),

                    const SizedBox(height: 15),

                    TextFormField(
                      obscureText: true,

                      decoration: customInputDecoration(
                        "Password",

                        Icons.lock_outline,
                      ),

                      validator: (value) =>
                          value!.isEmpty ? "Enter your password" : null,
                    ),

                    Align(
                      alignment: Alignment.centerRight,

                      child: TextButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ResetPasswordScreen(),
                            ),
                          );
                        }, // Navigate to ResetPassword

                        child: Text(
                          "Forgot Password?",

                          style: TextStyle(color: primaryTeal),
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    SizedBox(
                      width: double.infinity,

                      height: 50,

                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryTeal,

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),

                        onPressed: () {
                          if (_loginKey.currentState!.validate()) {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => HomePage(
                                  userEmail: _emailController.text.trim(),
                                ),
                              ),
                            );
                          }
                        },

                        child: const Text(
                          "Login",

                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      "Or Continue with",

                      style: TextStyle(color: Colors.black),
                    ),

                    const SizedBox(height: 15),

                    const SocialButtons(),

                    TextButton(
                      onPressed: () => Navigator.pop(context),

                      child: Text(
                        "Don't Have An Account? Create Account",

                        style: TextStyle(
                          color: primaryTeal,

                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------

// SIGNUP SCREEN (Updated with Logo)

// ---------------------------------------------------------

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();

  bool _agree = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SingleChildScrollView(
        child: Form(
          key: _formKey,

          child: Column(
            children: [
              // Header w
              Container(
                height: 220, // Adjusted Height

                width: double.infinity,

                decoration: BoxDecoration(
                  color: primaryTeal,

                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(30),

                    bottomRight: Radius.circular(30),
                  ),
                ),

                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),

                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,

                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Icon(
                        Icons.train_rounded,
                        color: Color.fromARGB(255, 244, 240, 234),
                        size: 50,
                      ),

                      SizedBox(height: 15),

                      Text(
                        "Create Account",

                        style: TextStyle(
                          color: Colors.white,

                          fontSize: 28,

                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        "Get started today and explore the world",

                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(25.0),

                child: Column(
                  children: [
                    TextFormField(
                      decoration: customInputDecoration(
                        "Full Name",

                        Icons.person_outline,
                      ),

                      validator: (value) =>
                          value!.isEmpty ? "Please enter your name" : null,
                    ),

                    const SizedBox(height: 15),

                    TextFormField(
                      decoration: customInputDecoration(
                        "Email Address",

                        Icons.email_outlined,
                      ),

                      validator: (value) =>
                          value!.isEmpty ? "Please enter email" : null,
                    ),

                    const SizedBox(height: 15),

                    TextFormField(
                      obscureText: true,

                      decoration: customInputDecoration(
                        "Password",

                        Icons.lock_outline,
                      ),

                      validator: (value) =>
                          value!.isEmpty ? "Please enter password" : null,
                    ),

                    Row(
                      children: [
                        Checkbox(
                          value: _agree,

                          activeColor: primaryTeal,

                          onChanged: (v) => setState(() => _agree = v!),
                        ),

                        const Expanded(
                          child: Text(
                            "I agree to Privacy Policy and User Agreement",

                            style: TextStyle(fontSize: 12),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    SizedBox(
                      width: double.infinity,

                      height: 50,

                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryTeal,

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),

                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            Navigator.push(
                              context,

                              MaterialPageRoute(
                                builder: (context) => const LoginScreen(),
                              ),
                            );
                          }
                        },

                        child: const Text(
                          "Create Account",

                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      "Or Continue with",

                      style: TextStyle(color: Colors.black),
                    ),

                    const SizedBox(height: 15),

                    const SocialButtons(),

                    TextButton(
                      onPressed: () => Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (context) => const LoginScreen(),
                        ),
                      ),

                      child: Text(
                        "Already Have An Account? Login",

                        style: TextStyle(
                          color: primaryTeal,

                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Social Buttons class
class SocialButtons extends StatelessWidget {
  const SocialButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.center,

      children: [
        Icon(FontAwesomeIcons.google, color: Colors.red, size: 25),

        SizedBox(width: 30),
        Icon(FontAwesomeIcons.facebook, color: Colors.blue, size: 25),

        SizedBox(width: 30),

        Icon(FontAwesomeIcons.apple, color: Colors.black, size: 25),
      ],
    );
  }
}
