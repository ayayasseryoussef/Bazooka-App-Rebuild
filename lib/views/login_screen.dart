import 'package:bazooka_app_redesign/core/constants/app_assets.dart';
import 'package:bazooka_app_redesign/core/theme/app_colors.dart';
import 'package:bazooka_app_redesign/core/theme/app_text_style.dart';
import 'package:bazooka_app_redesign/views/home_screen.dart';
import 'package:bazooka_app_redesign/widgets/divider.dart';
import 'package:bazooka_app_redesign/widgets/primary_button.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Spacer(),
            _customLogo(),
            SizedBox(height: 10),
            CustomTextField(
              label: 'البريد الإلكتروني',
              hint: 'أدخل بريدك الإلكتروني',
              icon: Icons.email_outlined,
            ),
            SizedBox(height: 20),

            CustomTextField(
              label: 'كلمة المرور',
              hint: 'أدخل كلمة المرور',
              isPassword: true,
            ),
            SizedBox(height: 10),

            _forgetPassword(context),
            SizedBox(height: 20),

            primaryButton(context, 'تسجيل الدخول', () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const HomeScreen()),
              );
            }),
            SizedBox(height: 25),

            dividerWithText(context, 'أو'),
            SizedBox(height: 30),

            _googleButton(context, () {}),
            SizedBox(height: 25),

            _createAccount(),

            Spacer(),
          ],
        ),
      ),
    );
  }
}

Widget _customLogo() {
  return Center(child: Image.asset(AppAssets.logo1));
}

class CustomTextField extends StatefulWidget {
  final String label;
  final String hint;
  final IconData? icon;
  final bool isPassword;

  const CustomTextField({
    super.key,
    required this.label,
    required this.hint,
    this.icon,
    this.isPassword = false,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool _isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.75,

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            widget.label,
            style: AppStyles.styleBold,
            textAlign: TextAlign.right,
          ),
          const SizedBox(height: 8),
          TextFormField(
            obscureText: widget.isPassword ? !_isPasswordVisible : false,
            textAlign: TextAlign.right,
            decoration: InputDecoration(
              hintText: widget.hint,
              hintStyle: AppStyles.styleGreyRegular,
              prefixIcon: widget.isPassword
                  ? IconButton(
                      icon: Icon(
                        _isPasswordVisible
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        color: AppColors.greyColor,
                      ),
                      onPressed: () {
                        setState(() {
                          _isPasswordVisible = !_isPasswordVisible;
                        });
                      },
                    )
                  : (widget.icon != null
                        ? Icon(widget.icon, color: AppColors.greyColor)
                        : null),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

Widget _forgetPassword(BuildContext context) {
  return SizedBox(
    width: MediaQuery.of(context).size.width * 0.75,

    child: Align(
      alignment: Alignment.centerLeft,
      child: TextButton(
        onPressed: () {},
        child: Text('نسيت كلمة المرور؟', style: AppStyles.styleGreyRegular),
      ),
    ),
  );
}

Widget _googleButton(BuildContext context, VoidCallback onTap) {
  return InkWell(
    onTap: onTap,
    child: Container(
      width: MediaQuery.of(context).size.width/2.2,
      height: 50,
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.greyColor),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(AppAssets.google, height: 24),
          const SizedBox(width: 8),
          Text("Google", style: AppStyles.styleBlackRegular.copyWith(fontWeight: FontWeight.w500)),
        ],
      ),
    ),
  );
}

Widget _createAccount() {
  return Center(
    child: RichText(
      text: TextSpan(
        text: "ليس لديك حساب؟ ",
        style: AppStyles.styleBlackRegular,
        children: [
          TextSpan(
            text: "إنشاء حساب جديد",
            style: AppStyles.styleBlackRegular.copyWith(
              color: AppColors.primaryColor,
            ),
          ),
        ],
      ),
    ),
  );
}
