import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:my_second_app/pages/home_page.dart';
import 'package:my_second_app/pages/sign_up_page.dart';
import 'package:my_second_app/widgets/app_button.dart';
import 'package:my_second_app/widgets/app_text_field.dart';

class Login extends StatelessWidget {
  const Login({super.key, required this.onThemeChanged});

  final ValueChanged<bool> onThemeChanged;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                const SizedBox(height: 40),
                Image.asset('assets/images/logo.png', width: 120),
                const SizedBox(height: 14),
                Text(
                  context.tr('login.title'),
                  textAlign: TextAlign.center,
                  style: textTheme.headlineMedium,
                ),
                Text(
                  context.tr('login.subtitle'),
                  style: TextStyle(color: colorScheme.onSurfaceVariant),
                ),
                const SizedBox(height: 16),
                AppTextField(
                  label: context.tr('login.email'),
                  icon: Icons.email,
                ),
                const SizedBox(height: 16),
                AppTextField(
                  label: context.tr('login.password'),
                  icon: Icons.lock,
                  isPassword: true,
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: TextButton(
                    onPressed: () {},
                    child: Text(context.tr('login.forgot')),
                  ),
                ),
                const SizedBox(height: 16),
                AppButton(
                  text: context.tr('login.button'),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            HomePage(onThemeChanged: onThemeChanged),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(context.tr('login.no_account')),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                SignUp(onThemeChanged: onThemeChanged),
                          ),
                        );
                      },
                      child: Text(context.tr('login.sign_up')),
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