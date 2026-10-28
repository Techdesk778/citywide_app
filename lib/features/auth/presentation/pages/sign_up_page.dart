import 'package:citywide_dev/core/utils/responsive.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';
import '../widgets/auth_button.dart';
import '../../../../core/widgets/custom_text_button.dart';
import '../../../../core/widgets/custom_text_field.dart';

class SignUpPage extends StatefulWidget {
  final VoidCallback togglePages;
  const SignUpPage({
    super.key,
    required this.togglePages,
  });

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _surnameController = TextEditingController();
  final _firstNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _surnameController.dispose();
    _firstNameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onSignUpPressed() {
    final surname = _surnameController.text.trim();
    final firstName = _firstNameController.text.trim();
    final phone = _phoneController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (email.isEmpty || password.isEmpty || firstName.isEmpty || surname.isEmpty || phone.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all required fields.')),
      );
      return;
    }

    context.read<AuthBloc>().add(SignUpRequested(
      surname: surname,
      firstName: firstName,
      email: email,
      password: password,
      phoneNumber: phone,
    ));
  }

  @override
  Widget build(BuildContext context) {
    final res = Responsive.of(context);

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        builder: (context, state) {
          return Stack(
            children: [
              Positioned.fill(
                child: Image.asset(
                  'lib/assets/images/city.jpg',
                  fit: BoxFit.cover,
                ),
              ),
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        AppColors.deepMidnight.withValues(alpha: 1.0),
                        AppColors.deepMidnight.withValues(alpha: 0.85),
                        AppColors.deepMidnight.withValues(alpha: 0.4),
                        AppColors.deepMidnight.withValues(alpha: 0.0),
                      ],
                      stops: const [0.0, 0.35, 0.7, 1.0],
                    ),
                  ),
                ),
              ),
              SafeArea(
                child: Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: res.maxContentWidth),
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: res.setSpacing(17),
                          vertical: res.setSpacing(20),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Image.asset('lib/assets/images/CWlogowhite 1.png'),
                            SizedBox(height: res.setSpacing(25)),
                            Center(
                              child: Text(
                                'Create Account',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: res.setFontSize(32),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            SizedBox(height: res.setSpacing(15)),
                            CustomTextField(
                              controller: _surnameController,
                              text: 'Surname',
                              icon: Icons.person,
                            ),
                            SizedBox(height: res.setSpacing(10)),
                            CustomTextField(
                              controller: _firstNameController,
                              text: 'First Name',
                              icon: Icons.person,
                            ),
                            SizedBox(height: res.setSpacing(10)),
                            CustomTextField(
                              controller: _phoneController,
                              text: 'Phone Number (e.g. 08101165193)',
                              icon: Icons.phone_android,
                            ),
                            SizedBox(height: res.setSpacing(10)),
                            CustomTextField(
                              controller: _emailController,
                              text: 'Email',
                              icon: Icons.email,
                            ),
                            SizedBox(height: res.setSpacing(10)),
                            CustomTextField(
                              controller: _passwordController,
                              text: 'Password',
                              icon: Icons.lock_clock_outlined,
                              obscureText: true,
                            ),
                            SizedBox(height: res.setSpacing(15)),

                            BlocBuilder<AuthBloc, AuthState>(
                              builder: (context, buttonState) {
                                if (buttonState is AuthLoading) {
                                  return const Center(
                                    child: CircularProgressIndicator(color: Colors.white),
                                  );
                                }
                                return AuthButton(
                                  label: 'Create Account',
                                  onTap: _onSignUpPressed,
                                );
                              },
                            ),

                            SizedBox(height: res.setSpacing(10)),
                            Text(
                              'Or',
                              style: TextStyle(
                                color: AppColors.champagneGold,
                                fontWeight: FontWeight.bold,
                                fontSize: res.setFontSize(16),
                              ),
                            ),
                            SizedBox(height: res.setSpacing(15)),

                            CustomTextButton(
                              text: 'Login',
                              fontSize: res.setFontSize(20),
                              textColor: Colors.white,
                              onTap: widget.togglePages,
                            ),

                            SizedBox(height: res.setSpacing(20)),
                            Text(
                              'Citywide 2026',
                              style: TextStyle(
                                color: Colors.white54,
                                fontSize: res.setFontSize(14),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
