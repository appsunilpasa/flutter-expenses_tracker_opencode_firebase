import 'package:flutter/material.dart';

import 'package:app09/common/utils/validators.dart';
import 'package:app09/features/auth/view/sign_in_screen.dart';
import 'package:app09/features/auth/view/widgets/auth_header.dart';
import 'package:app09/features/auth/view/widgets/auth_primary_button.dart';
import 'package:app09/features/auth/view/widgets/auth_text_field.dart';

/// Called when the sign up form is valid. Firebase logic will use this later.
typedef SignUpSubmitted = void Function({
  required String username,
  required String email,
  required String password,
});

/// Sign up screen UI. Registration is wired up in the auth controller.
class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key, this.onSignUp, this.onSignInTapped});

  final SignUpSubmitted? onSignUp;
  final VoidCallback? onSignInTapped;

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    FocusScope.of(context).unfocus();
    widget.onSignUp?.call(
      username: _usernameController.text.trim(),
      email: _emailController.text.trim(),
      password: _passwordController.text,
    );
  }

  void _goToSignIn() {
    final callback = widget.onSignInTapped;
    if (callback != null) {
      callback();
      return;
    }

    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => const SignInScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const AuthHeader(
                      icon: Icons.person_add_alt_1_rounded,
                      title: 'Create Account',
                      subtitle:
                          'Start tracking your expenses in a few seconds.',
                    ),
                    const SizedBox(height: 32),
                    AuthTextField(
                      label: 'Username',
                      hint: 'Your name',
                      icon: Icons.person_outline_rounded,
                      controller: _usernameController,
                      validator: (value) =>
                          Validators.requiredField(value, 'Username'),
                      textInputAction: TextInputAction.next,
                      autofillHints: const [AutofillHints.name],
                    ),
                    const SizedBox(height: 18),
                    AuthTextField(
                      label: 'Email',
                      hint: 'you@example.com',
                      icon: Icons.alternate_email_rounded,
                      controller: _emailController,
                      validator: Validators.email,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      autofillHints: const [AutofillHints.email],
                    ),
                    const SizedBox(height: 18),
                    AuthTextField(
                      label: 'Password',
                      hint: 'At least 6 characters',
                      icon: Icons.lock_outline_rounded,
                      controller: _passwordController,
                      validator: Validators.password,
                      obscureText: _obscurePassword,
                      textInputAction: TextInputAction.done,
                      autofillHints: const [AutofillHints.newPassword],
                      suffixIcon: IconButton(
                        onPressed: () => setState(
                          () => _obscurePassword = !_obscurePassword,
                        ),
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          size: 20,
                        ),
                        tooltip: _obscurePassword
                            ? 'Show password'
                            : 'Hide password',
                      ),
                    ),
                    const SizedBox(height: 28),
                    AuthPrimaryButton(
                      label: 'Sign Up',
                      onPressed: _submit,
                    ),
                    const SizedBox(height: 20),
                    Wrap(
                      alignment: WrapAlignment.center,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          'Already have an account?',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        TextButton(
                          onPressed: _goToSignIn,
                          child: const Text('Sign In'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
