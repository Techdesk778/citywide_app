import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:citywide_dev/core/utils/responsive.dart';
import 'package:citywide_dev/features/auth/presentation/widgets/auth_button.dart';
import 'package:citywide_dev/features/auth/presentation/widgets/custom_text_button.dart';
import 'package:citywide_dev/features/auth/presentation/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';

class LoginPage extends StatefulWidget {
  final VoidCallback togglePages;
  const LoginPage({
    super.key,
    required this.togglePages,
  });

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onLoginPressed() {
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter email and password.')),
      );
      return;
    }

    context.read<AuthBloc>().add(LoginRequested(
      email: email,
      password: password,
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
                            SizedBox(height: res.setSpacing(40)),
                            Center(
                              child: Text(
                                'Log In',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: res.setFontSize(35),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            SizedBox(height: res.setSpacing(20)),

                            CustomTextField(
                              controller: _emailController,
                              text: 'Email',
                              icon: Icons.person,
                            ),
                            SizedBox(height: res.setSpacing(10)),

                            CustomTextField(
                              controller: _passwordController,
                              text: 'Password',
                              icon: Icons.lock_clock_outlined,
                              obscureText: true,
                            ),
                            SizedBox(height: res.setSpacing(10)),
                            Align(
                              alignment: Alignment.centerRight,
                              child: CustomTextButton(
                                text: 'Forgot Password?',
                                fontSize: res.setFontSize(14),
                                textColor: AppColors.champagneGold,
                                onTap: () => context.push('/forgot-password'),
                              ),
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
                                  label: 'Login',
                                  onTap: _onLoginPressed,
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
                            SizedBox(height: res.setSpacing(20)),


                            BlocListener<AuthBloc, AuthState>(
                              listener: (context, state) {
                                if (state is Unauthenticated) {
                                  ScaffoldMessenger.of(context).clearSnackBars();
                                }
                              },
                              child: CustomTextButton(
                                text: 'Create Account',
                                fontSize: res.setFontSize(20),
                                textColor: Colors.white,
                                onTap: () {
                                  ScaffoldMessenger.of(context).clearSnackBars();
                                  widget.togglePages();
                                },
                              ),
                            ),
                            SizedBox(height: res.setSpacing(30)),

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