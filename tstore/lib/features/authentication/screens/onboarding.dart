import 'package:flutter/material.dart';
import 'package:tstore/utils/constants/text_strings.dart';
import 'package:tstore/utils/constants/image_strings.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  @override
  void initState() {
    super.initState();
    redirect();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: OnBoardingPage(
          onBoardingModel: OnBoardingModel(
            image: TImages.onBoardingImage1,
            title: TTexts.onBoardingTitle1,
            subTitle: TTexts.onBoardingSubTitle1,
          ),
        ),
      ),
    );
  }

  Future<void> redirect() async {
    await Future.delayed(const Duration(seconds: 2));
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const OnBoardingScreen()),
    );
  }
}

class OnBoardingPage extends StatelessWidget {
  final OnBoardingModel onBoardingModel;

  const OnBoardingPage({required this.onBoardingModel, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(onBoardingModel.image),
        Text(onBoardingModel.title),
        Text(onBoardingModel.subTitle),
      ],
    );
  }
}

class OnBoardingModel {
  final String image;
  final String title;
  final String subTitle;

  OnBoardingModel({
    required this.image,
    required this.title,
    required this.subTitle,
  });
}