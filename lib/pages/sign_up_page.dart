import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:my_second_app/pages/home_page.dart';
import 'package:my_second_app/widgets/app_button.dart';
import 'package:my_second_app/widgets/app_text_field.dart';

class SignUp extends StatelessWidget {
  const SignUp({super.key, required this.onThemeChanged});

  final ValueChanged<bool> onThemeChanged;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                Image.asset('assets/images/logo.png', width: 120),
                const SizedBox(height: 14),
                Text(
                  context.tr('signup.title'),
                  textAlign: TextAlign.center,
                  style: textTheme.headlineMedium,
                ),
                Text(
                  context.tr('signup.subtitle'),
                  style: TextStyle(color: colorScheme.onSurfaceVariant),
                ),
                const SizedBox(height: 16),
                AppTextField(
                  label: context.tr('signup.name'),
                  icon: Icons.person,
                ),
                const SizedBox(height: 16),
                AppTextField(
                  label: context.tr('signup.email'),
                  icon: Icons.email,
                ),
                const SizedBox(height: 16),
                AppTextField(
                  label: context.tr('signup.password'),
                  icon: Icons.lock,
                  isPassword: true,
                ),
                const SizedBox(height: 16),
                AppTextField(
                  label: context.tr('signup.confirm'),
                  icon: Icons.lock,
                  isPassword: true,
                ),
                const SizedBox(height: 32),
                AppButton(
                  text: context.tr('signup.button'),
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
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(context.tr('signup.have_account')),
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text(context.tr('signup.login')),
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