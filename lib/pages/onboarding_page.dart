import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:my_second_app/pages/login_page.dart';
import 'package:my_second_app/widgets/onboarding_image.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key, required this.onThemeChanged});

  final ValueChanged<bool> onThemeChanged;

  void goToLogin(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => Login(onThemeChanged: onThemeChanged),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    final pageDecoration = PageDecoration(
      pageColor: colorScheme.surface,
      titleTextStyle: TextStyle(
        fontSize: 26,
        fontWeight: FontWeight.bold,
        color: colorScheme.onSurface,
      ),
      bodyTextStyle: TextStyle(
        fontSize: 17,
        color: colorScheme.onSurfaceVariant,
      ),
    );

    return IntroductionScreen(
      globalBackgroundColor: colorScheme.surface,
      pages: [
        PageViewModel(
          title: context.tr('onboarding.first.title'),
          body: context.tr('onboarding.first.text'),
          image: const OnboardingImage(imagePath: 'assets/images/fav_bouq.jpeg'),
          decoration: pageDecoration,
        ),
        PageViewModel(
          title: context.tr('onboarding.second.title'),
          body: context.tr('onboarding.second.text'),
          image: const OnboardingImage(imagePath: 'assets/images/flowers.jpeg'),
          decoration: pageDecoration,
        ),
        PageViewModel(
          title: context.tr('onboarding.third.title'),
          body: context.tr('onboarding.third.text'),
          image: const OnboardingImage(imagePath: 'assets/images/pink_bouquet.jpeg'),
          decoration: pageDecoration,
        ),
      ],
      showSkipButton: true,
      skip: Text(context.tr('onboarding.skip')),
      next: Text(context.tr('onboarding.next')),
      done: Text(
        context.tr('onboarding.done'),
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      onSkip: () => goToLogin(context),
      onDone: () => goToLogin(context),
      dotsDecorator: DotsDecorator(
        activeColor: colorScheme.primary,
        color: colorScheme.outlineVariant,
      ),
    );
  }
}