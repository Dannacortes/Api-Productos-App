import 'package:app_mobil/components/custom_text_field.dart';
//import 'package:app_mobil/components/primary_button.dart';
import 'package:app_mobil/constants/custom_colors.dart';
import 'package:app_mobil/presentation/screens/login_screen.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class SingupScreen extends StatefulWidget {
  const SingupScreen({super.key});

  @override
  State<SingupScreen> createState() => _SingupScreenState();
}

class _SingupScreenState extends State<SingupScreen> {
  final TextEditingController _textController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isAcceptedTerms = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                Text(
                  'Create Account',
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
                const SizedBox(height: 10),
                Text(
                  'Please fill the input below here',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 30),
                CustomTextField(
                  label: 'Full Name',
                  controller: _textController,
                  placeholder: 'Enter your full name',
                  //hintText: 'Full Name',
                  //prefixIcon: Icons.person,
                ),
                const SizedBox(height: 20),
                CustomTextField(
                  label: 'Email Address',
                  controller: _emailController,
                  placeholder: 'Enter your email address',
                  //hintText: 'Email Address',
                  //prefixIcon: Icons.email,
                ),
                const SizedBox(height: 20),
                CustomTextField(
                  label: 'Password',
                  controller: _passwordController,
                  placeholder: 'Enter your password',
                  //hintText: 'Password',
                  //prefixIcon: Icons.lock,
                  isPassword: true,
                ),
                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      // Handle sign up logic here
                    },
                    child: const Text('Sign Up'),
                  ),
                ),
                Align(
                  alignment: Alignment.center,
                  child: RichText(
                    text: TextSpan(
                      text: "Already a member? ",
                      style: Theme.of(context).textTheme.bodyMedium,
                      children: [
                        TextSpan(
                          text: 'Login',
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(color: CustomColors.secondaryColor),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => LoginScreen(),
                                ),
                              );
                            },
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Checkbox(
                      activeColor: CustomColors.secondaryColor,
                      side: BorderSide(color: CustomColors.secondaryColor),
                      value: _isAcceptedTerms,
                      onChanged: (value) {
                        setState(() {
                          _isAcceptedTerms = value ?? false;
                        });
                      },
                    ),
                    Text(
                      'Acept Terms & Conditions',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: CustomColors.secondaryColor,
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
  }
}
