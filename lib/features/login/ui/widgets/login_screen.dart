import 'package:doctor_booking_app/core/widgets/app_text_button.dart';
import 'package:doctor_booking_app/core/widgets/app_text_form_field.dart';
import 'package:doctor_booking_app/features/login/ui/widgets/already_have_account_text.dart';
import 'package:doctor_booking_app/features/login/ui/widgets/terms_and_conditions_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/helpers/spacing.dart';
import '../../../../core/theming/styles.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  bool _isObscureText = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 30.h, horizontal: 30.w),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Welcome Back", style: TextStyles.font24BlueBold),

                verticalSpace(8.h),

                Text(
                  "We're excited to have you back, can't wait to see what you've been up to since you last logged in.",
                  style: TextStyles.font14GreyRegular,
                ),

                verticalSpace(36.h),

                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      const AppTextFormField(hintText: "Email"),

                      verticalSpace(18),

                      AppTextFormField(
                        hintText: "Password",
                        isObscureText: _isObscureText,
                        suffixIcon: GestureDetector(
                          onTap: () {
                            setState(() {
                              _isObscureText = !_isObscureText;
                            });
                          },
                          child: Icon(
                            _isObscureText
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                        ),
                      ),

                      verticalSpace(24),

                      Align(
                        alignment: AlignmentDirectional.centerEnd,
                        child: Text(
                          "Forgot Password",
                          style: TextStyles.font13BlueRegular,
                        ),
                      ),

                      verticalSpace(40),

                      AppTextButton(
                        buttonText: "Login",
                        textStyle: TextStyles.font16WhiteSemiBold,
                        onPressed: () {},
                      ),

                      // todo: add sign in with [google, facebook and apple] button


                      verticalSpace(16),
                      const TermsAndConditionsText(),
                      verticalSpace(60),
                      const AlreadyHaveAccountText(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
