import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:wallet/shared/theme.dart';
import 'package:wallet/ui/widgets/buttons.dart';

class OnbordingPage extends StatefulWidget {
  const OnbordingPage({super.key});

  @override
  State<OnbordingPage> createState() => _OnbordingPageState();
}

class _OnbordingPageState extends State<OnbordingPage> {
  int currentIndex = 0;
  final CarouselSliderController carouselController =
      CarouselSliderController();

  List<String> titles = [
    'Grow Your\nFinacial Today',
    'Build from\nZero to Freedom',
    'Start Together'
  ];

  List<String> subtitles = [
    'Our system is helping you to\nachieve a better goal',
    'We prodive tips for you so that\nyou can adept easier',
    'We will guide you to where\nyou wanted it too',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        // biar tidak bentrok dengan status bar
        child: SingleChildScrollView(
          // scroll kalau kepanjangan
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // pakai SizedBox biar gambar tetap proporsional
              SizedBox(
                height: 331,
                child: CarouselSlider(
                  items: [
                    Image.asset('assets/images/Onboarding_1.png', height: 331),
                    Image.asset('assets/images/Onboarding_2.png', height: 331),
                    Image.asset('assets/images/Onboarding_3.png', height: 331),
                  ],
                  options: CarouselOptions(
                    height: 331,
                    viewportFraction: 1,
                    enableInfiniteScroll: false,
                    onPageChanged: (index, reason) {
                      setState(() {
                        currentIndex = index;
                      });
                    },
                  ),
                  carouselController: carouselController,
                ),
              ),
              const SizedBox(height: 60),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 24),
                padding:
                    const EdgeInsets.symmetric(horizontal: 22, vertical: 24),
                decoration: BoxDecoration(
                  color: whiteColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    Text(
                      titles[currentIndex],
                      style: blackTextStyle.copyWith(
                        fontSize: 20,
                        fontWeight: semiBold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 26),
                    Text(
                      subtitles[currentIndex],
                      style: greyTextStyle.copyWith(fontSize: 16),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: currentIndex == 2 ? 38 : 50),
                    currentIndex == 2
                        ? Column(
                            children: [
                              CustomeFilledButton(
                                title: 'Get Started',
                                onPressed: () {
                                  Navigator.pushNamedAndRemoveUntil(
                                    context,
                                    '/sign-up',
                                    (context) => false,
                                  );
                                },
                              ),
                              const SizedBox(height: 20),
                              CustomTextButton(
                                title: 'Sign In',
                                onPressed: () {
                                  Navigator.pushNamedAndRemoveUntil(
                                    context,
                                    '/sign-in',
                                    (route) => false,
                                  );
                                },
                              ),
                            ],
                          )
                        : Row(
                            children: [
                              for (int i = 0; i < 3; i++)
                                Container(
                                  width: 12,
                                  height: 12,
                                  margin: const EdgeInsets.only(right: 10),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: currentIndex == i
                                        ? blueColor
                                        : lightBackgroundColor,
                                  ),
                                ),
                              CustomeFilledButton(
                                width: 150,
                                title: 'Continue',
                                onPressed: () {
                                  carouselController.nextPage();
                                },
                              ),
                              const Spacer(),
                            ],
                          ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
