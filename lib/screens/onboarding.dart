import 'package:flutter/material.dart';
import 'package:football/model/onboarding.dart';
import 'package:football/utils/storage_util.dart';
import 'package:lottie/lottie.dart';

class OnBoardingScreen extends StatelessWidget {
  final listOnBoarding = [
    OnBoarding(
        "https://assets7.lottiefiles.com/packages/lf20_e4mqXr/ball_04.json",
        "League",
        "Everything from quoting to voice mail, "
            "to anything soccer goes into here and not is the time to do that"
            "to anything soccer goes into here and not is the time to do that"),
    OnBoarding(
        "https://assets7.lottiefiles.com/packages/lf20_bD8Yze.json",
        "Team",
        "Everything from quoting to voice mail, "
            "to anything soccer goes into here and not is the time to do that"
            "to anything soccer goes into here and not is the time to do that"),
    OnBoarding(
        "https://assets4.lottiefiles.com/datafiles/KbKSrbWahtNPvY6/data.json",
        "News",
        "Everything from quoting to voice mail, "
            "to anything soccer goes into here and not is the time to do that"
            "to anything soccer goes into here and not is the time to do that")
  ];

  final pageIndexNotifier = ValueNotifier<int>(0);
  final PageController _pageController = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: <Widget>[
          PageView.builder(
            onPageChanged: (index) {
              pageIndexNotifier.value = index;
            },
            controller: _pageController,
            itemCount: listOnBoarding.length,
            itemBuilder: (BuildContext context, int index) {
              return OnBoardingItem(
                onBoarding: listOnBoarding[index],
                index: index,
              );
            },
          ),
          Positioned(
            bottom: 20.0,
            left: 10.0,
            right: 10.0,
            child: ValueListenableBuilder(
              valueListenable: pageIndexNotifier,
              builder: (context, index, child) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    TextButton(
                      onPressed: () {},
                      child: const Text(
                        "Skip",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                    Row(
                      children: <Widget>[
                        Icon(Icons.circle,
                            size: 6.0,
                            color: index == 0 ? Colors.blue : Colors.grey),
                        Icon(Icons.circle,
                            size: 6.0,
                            color: index == 1 ? Colors.blue : Colors.grey),
                        Icon(Icons.circle,
                            size: 6.0,
                            color: index == 2 ? Colors.blue : Colors.grey)
                      ],
                    ),
                    TextButton(
                      onPressed: () {
                        if (index != 2) {
                          _pageController.nextPage(
                              duration: const Duration(milliseconds: 400),
                              curve: Curves.easeInOut);
                        } else {
                          navigateToHome(context);
                        }
                      },
                      child: Text(
                        index == 2 ? "Get started" : "Next",
                        style: const TextStyle(color: Colors.blue),
                      ),
                    )
                  ],
                );
              },
            ),
          )
        ],
      ),
    );
  }

  void navigateToHome(BuildContext context) async {
    await StorageUtil.setBool(StorageUtil.HAS_BOARDED, true);
    Navigator.of(context).pushReplacementNamed("/home");
  }
}

class OnBoardingItem extends StatelessWidget {
  final OnBoarding onBoarding;
  final int index;

  const OnBoardingItem({
    super.key,
    required this.onBoarding,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              const Spacer(),

              // ✅ استخدم Lottie بدل الـ Icon
              Lottie.network(
                onBoarding.imageAsset,
                height: 250,
                repeat: true,
                animate: true,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(
                    Icons.error,
                    color: Colors.red,
                    size: 80,
                  );
                },
              ),

              // 🟨 الكود القديم (احتياطي)
              /*
              Icon(
                index == 0
                    ? Icons.sports_soccer
                    : index == 1
                        ? Icons.groups
                        : Icons.newspaper,
                size: 120,
                color: Colors.blue,
              ),
              */

              const SizedBox(height: 40),
              Text(
                onBoarding.headerTitle,
                style: const TextStyle(
                  fontSize: 28.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Text(
                  onBoarding.subHeaderTitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                    color: Colors.grey[700],
                  ),
                ),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
