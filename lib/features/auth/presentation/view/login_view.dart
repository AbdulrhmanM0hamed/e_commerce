import 'package:flutter/material.dart';
import 'package:e_commerce/core/utils/common/custom_text_field.dart';
import 'package:e_commerce/core/utils/common/custom_button.dart';
import 'package:e_commerce/core/utils/constant/app_assets.dart';
import 'package:e_commerce/core/utils/constant/font_manger.dart';
import 'package:e_commerce/core/utils/constant/styles_manger.dart';
import 'package:e_commerce/core/utils/theme/app_colors.dart';
import 'package:e_commerce/core/utils/validators/form_validators.dart';
import 'package:e_commerce/features/auth/presentation/widgets/social_auth_button.dart';
import 'package:e_commerce/features/home/presentation/view/bottom_nav_bar.dart';
import 'package:e_commerce/generated/l10n.dart';

class LoginView extends StatefulWidget {
  static const String routeName = '/login';

  const LoginView({Key? key}) : super(key: key);

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _login() {
    // if (_formKey.currentState!.validate()) {
    //   // Implement login logic here
    //   setState(() {
    //     _isLoading = true;
    //   });
      
    //   // Simulating API call
    //   Future.delayed(const Duration(seconds: 2), () {
    //     setState(() {
    //       _isLoading = false;
    //     });
    //     // Navigate to home screen after successful login
      
    //   });
    // }
      Navigator.pushReplacementNamed(context, BottomNavBar.routeName);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final S s = S.of(context);
    
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // App Logo
                  SizedBox(height: size.height * 0.03),
                  Center(
                    child: Image.asset(
                      AppAssets.logo,
                      height: 120,
                    ),
                  ),
                  SizedBox(height: size.height * 0.03),
                  
                  // Login Text
                  Text(
                    s.login,
                    style: getBoldStyle(
                      fontFamily: FontConstant.cairo,
                      fontSize: FontSize.size24,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  
                  // Welcome Text
                  Text(
                    s.welcomeBackDesc,
                    style: getRegularStyle(
                      fontFamily: FontConstant.cairo,
                      fontSize: FontSize.size16,
                      color: AppColors.textSecondary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 32),
                  
                  // Email/Username Field
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        s.email,
                        style: getMediumStyle(
                          fontFamily: FontConstant.cairo,
                          fontSize: FontSize.size14,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      CustomTextField(
                        controller: _emailController,
                        hint: s.writeEmail,
                        keyboardType: TextInputType.emailAddress,
                        validator: FormValidators.validateEmail,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  
                  // Password Field
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        s.password,
                        style: getMediumStyle(
                          fontFamily: FontConstant.cairo,
                          fontSize: FontSize.size14,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      CustomTextField(
                        controller: _passwordController,
                        hint: s.writePassword,
                        obscureText: true,
                        validator: FormValidators.validatePasswordLogin,
                      ),
                    ],
                  ),
                  
                  // Forgot Password
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        Navigator.pushNamed(context, '/forgot-password');
                      },
                      child: Text(
                        s.forgotPassword,
                        style: getRegularStyle(
                          fontFamily: FontConstant.cairo,
                          fontSize: FontSize.size14,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Login Button
                  CustomButton(
                    text: s.login,
                    isLoading: _isLoading,
                    onPressed: () {
                        Navigator.pushReplacementNamed(context, BottomNavBar.routeName);

                    },
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // OR Divider
                  Row(
                    children: [
                      const Expanded(
                        child: Divider(
                          color: AppColors.border,
                          thickness: 1,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          s.or,
                          style: getRegularStyle(
                            fontFamily: FontConstant.cairo,
                            fontSize: FontSize.size14,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ),
                      const Expanded(
                        child: Divider(
                          color: AppColors.border,
                          thickness: 1,
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Social Logins
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SocialAuthButton(
                        iconPath: AppAssets.applIcon,
                        onPressed: () {
                          // Implement Apple login
                        },
                      ),
                      const SizedBox(width: 16),
                      SocialAuthButton(
                        iconPath: AppAssets.facebookIcon,
                        onPressed: () {
                          // Implement Facebook login
                        },
                      ),
                      const SizedBox(width: 16),
                      SocialAuthButton(
                        iconPath: AppAssets.googleIcon,
                        onPressed: () {
                          // Implement Google login
                        },
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 32),
                  
                  // Register Link
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        s.dontHaveAccount,
                        style: getRegularStyle(
                          fontFamily: FontConstant.cairo,
                          fontSize: FontSize.size14,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pushNamed(context, '/register');
                        },
                        child: Text(
                          s.signup,
                          style: getBoldStyle(
                            fontFamily: FontConstant.cairo,
                            fontSize: FontSize.size14,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
} 