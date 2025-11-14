import 'package:flutter/material.dart';

import '../widgets/app_bar_custom.dart';
import '../widgets/reusable_text_feild.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({Key? key}) : super(key: key);
  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController nameC = TextEditingController();
  final TextEditingController emailC = TextEditingController();
  final TextEditingController passC = TextEditingController();

  void _signup() {
    if (!_formKey.currentState!.validate()) return;
    // fake signup - go back to login
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Account created (demo). Please login.')));
    Future.delayed(Duration(milliseconds: 500), () {
      Navigator.pop(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: commonAppBar('Sign Up'),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              ReusableTextField(hint: 'Full name', controller: nameC, validator: (v) => v == null || v.isEmpty ? 'Enter name' : null),
              SizedBox(height: 12),
              ReusableTextField(hint: 'Email', controller: emailC, keyboardType: TextInputType.emailAddress, validator: (v) {
                if (v == null || !v.contains('@')) return 'Enter valid email';
                return null;
              }),
              SizedBox(height: 12),
              ReusableTextField(hint: 'Password', controller: passC, obscure: true, validator: (v) {
                if (v == null || v.length < 6) return 'Min 6 chars';
                return null;
              }),
              SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(onPressed: _signup, child: Text('Create Account')),
              )
            ],
          ),
        ),
      ),
    );
  }
}
