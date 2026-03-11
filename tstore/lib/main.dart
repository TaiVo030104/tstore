import 'package:flutter/material.dart';
import 'package:tstore/utils/constants/text_strings.dart';
import 'package:tstore/utils/constants/image_strings.dart';
import 'package:tstore/utils/theme/theme.dart';
import 'package:tstore/features/authentication/screens/onboarding.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: TTexts.appName,
      theme: TAppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      home:  OnBoardingScreen(),
    );
  }
}
