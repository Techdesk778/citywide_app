import 'package:citywide_dev/core/utils/responsive.dart';
import 'package:citywide_dev/features/auth/presentation/widgets/auth_button.dart';
import 'package:citywide_dev/features/auth/presentation/widgets/custom_text_field.dart';
import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _onResetPressed() {
    final email = _emailController.text.trim();
    if (email.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your email.')),
      );
      return;
    }
    context.read<AuthBloc>().add(PasswordResetRequested(email));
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
          if (state is AuthPasswordResetSent) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Password reset email sent!')),
            );
            context.pop();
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
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: res.setSpacing(17),
                    vertical: res.setSpacing(20),
                  ),
                  child: Column(
                    children: [
                      Align(
                        alignment: Alignment.topLeft,
                        child: IconButton(
                          icon: const Icon(Icons.arrow_back, color: Colors.white),
                          onPressed: () => context.pop(),
                        ),
                      ),
                      Expanded(
                        child: Center(
                          child: ConstrainedBox(
                            constraints: BoxConstraints(maxWidth: res.maxContentWidth),
                            child: SingleChildScrollView(
                              physics: const BouncingScrollPhysics(),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Image.asset('lib/assets/images/CWlogowhite 1.png'),
                                  SizedBox(height: res.setSpacing(40)),
                                  Center(
                                    child: Text(
                                      'Forgot Password',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: res.setFontSize(30),
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: res.setSpacing(10)),
                                  Text(
                                    'Enter your email to receive a password reset link.',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: res.setFontSize(14),
                                    ),
                                  ),
                                  SizedBox(height: res.setSpacing(30)),
                                  CustomTextField(
                                    controller: _emailController,
                                    text: 'Email',
                                    icon: Icons.email,
                                  ),
                                  SizedBox(height: res.setSpacing(25)),
                                  BlocBuilder<AuthBloc, AuthState>(
                                    builder: (context, buttonState) {
                                      if (buttonState is AuthLoading) {
                                        return const Center(
                                          child: CircularProgressIndicator(color: Colors.white),
                                        );
                                      }
                                      return AuthButton(
                                        label: 'Send Reset Link',
                                        onTap: _onResetPressed,
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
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