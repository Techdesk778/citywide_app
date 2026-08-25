import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../theme/app_colors.dart';
import '../cubits/auth_cubit.dart';
import '../cubits/auth_state.dart';
import '../widgets/auth_button.dart';
import '../widgets/custom_text_button.dart';
import '../widgets/custom_text_field.dart';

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
  final _otherNamesController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _surnameController.dispose();
    _firstNameController.dispose();
    _otherNamesController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onSignUpPressed() {
    final surname = _surnameController.text.trim();
    final firstName = _firstNameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (email.isEmpty || password.isEmpty || firstName.isEmpty || surname.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all required fields.')),
      );
      return;
    }

    context.read<AuthCubit>().signUp(
      surname: surname,
      firstName: firstName,
      email: email,
      password: password,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
          if (state is Authenticated) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Welcome, ${state.user.firstName}! Account created.')),
            );
            context.go('/home');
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
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 20),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Image.asset('lib/assets/images/CWlogowhite 1.png'),
                          const SizedBox(height: 30),
                          const Center(
                            child: Text(
                              'Create Account',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 35,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(height: 15),
                          CustomTextField(
                            controller: _surnameController,
                            text: 'Surname',
                            icon: Icons.person,
                          ),
                          const SizedBox(height: 10),
                          CustomTextField(
                            controller: _firstNameController,
                            text: 'First Name',
                            icon: Icons.person,
                          ),
                          const SizedBox(height: 10),
                          CustomTextField(
                            controller: _otherNamesController,
                            text: 'Other Names',
                            icon: Icons.person,
                          ),
                          const SizedBox(height: 10),
                          CustomTextField(
                            controller: _emailController,
                            text: 'Email',
                            icon: Icons.email,
                          ),
                          const SizedBox(height: 10),
                          CustomTextField(
                            controller: _passwordController,
                            text: 'Password',
                            icon: Icons.lock_clock_outlined,
                            obscureText: true,
                          ),
                          const SizedBox(height: 15),

                          BlocBuilder<AuthCubit, AuthState>(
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

                          const SizedBox(height: 10),
                          Text(
                            'Or',
                            style: TextStyle(
                              color: AppColors.champagneGold,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 15),

                          CustomTextButton(
                            text: 'Login',
                            fontSize: 20,
                            textColor: Colors.white,
                            onTap: widget.togglePages,
                          ),

                          const SizedBox(height: 30),
                          const Text(
                            'Citywide 2026',
                            style: TextStyle(color: Colors.white54),
                          ),
                        ],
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