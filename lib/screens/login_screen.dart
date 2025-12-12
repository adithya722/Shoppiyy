import 'package:flutter/material.dart';
import 'dashboard_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
bool _obscurePassword = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     body: Container(
        // Beautiful Orange to White Gradient Background
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.white,
              
              Colors.white,
              Color(0xFFFFF3E0),
            ],
            stops: [0.0, 0.4, 1.0],
          ),
        ),
        child: SafeArea(
        child: ListView(
         padding: const EdgeInsets.all(24.0),
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 50),
                const Text('Hello Again!', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                const Text('Welcome back you\'ve', style: TextStyle(fontSize: 22)),
                const Text(' been missed!', style: TextStyle(fontSize:22)),
                const SizedBox(height: 50),
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                    TextFormField(
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
            hintText: 'Enter email',
            hintStyle: const TextStyle(color: Colors.grey),
            filled: true,
            fillColor: Colors.white,
            prefixIcon: const Icon(Icons.email_outlined, color: Colors.grey),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: Colors.grey, width: 1.5),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: Colors.grey, width: 1.5),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: Color(0xFFFF6D00), width: 2),
            ),
                    ),
                    validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your email';
            }
            if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
              return 'Please enter a valid email';
            }
            return null;
                    },
                  ),
            
                  const SizedBox(height: 16),
            
                  // Password Field with Show/Hide Icon
                  TextFormField(
                    obscureText: _obscurePassword,
                    decoration: InputDecoration(
            hintText: 'Password',
             hintStyle: const TextStyle(color: Colors.grey),
            filled: true,
            fillColor: Colors.white,
            prefixIcon: const Icon(Icons.lock_outline, color: Colors.grey),
            suffixIcon: IconButton(
              icon: Icon(
                _obscurePassword ? Icons.visibility_off : Icons.visibility,
                color: Colors.grey,
              ),
              onPressed: () {
                setState(() {
                  _obscurePassword = !_obscurePassword;
                });
              },
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: Colors.grey, width: 1.5),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: Colors.grey, width: 1.5),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: Color(0xFFFF6D00), width: 2),
            ),
                    ),
                    validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your password';
            }
            if (value.length < 6) {
              return 'Password must be at least 6 characters';
            }
            return null;
                    },
                  ),
            
                  const SizedBox(height: 12),
            
                  // Recovery Password Link
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
            onPressed: () {},
            child:  Text(
              'Recovery Password',
              style: TextStyle(color: Color.fromARGB(255, 125, 123, 123)),
            ),
                    ),
                  ),
                
                     const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF6D00),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  // Only Top-Left & Bottom-Right corners rounded
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.only(
            topLeft: Radius.circular(10),
             topRight: Radius.circular(10),
            bottomRight: Radius.circular(10),
            bottomLeft: Radius.circular(10),
                    ),
                  ),
                ),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) =>  DashboardScreen()),
                    );
                  }
                },
                child: const Text(
                  'Sign in',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 20),
                        child: Row(children: [Expanded(child: Divider()), Text('  or continue with  '), Expanded(child: Divider())]),
                      ),
                      Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _socialButton('assets/googles.png'),
                _socialButton('assets/apples.png'),
                _socialButton('assets/fb.png'),
              ],
            ),
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text('Not a member? '),
                          TextButton(onPressed: () {}, child: const Text('Register now', style: TextStyle(color: Color(0xFFFF6D00)))),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
     ), );
  }

  Widget _socialButton(String imagePath) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 12),
    child: Container(
      width: 64,
      height:50,
      decoration: BoxDecoration(
        // color: Colors.white.withOpacity(0.0),   // Very slight white tint
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white, width: 2),
       
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Image.asset(
          imagePath,
          fit: BoxFit.contain,
        ),
      ),
    ),
  );
}
}