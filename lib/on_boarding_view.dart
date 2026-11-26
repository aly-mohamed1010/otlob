import 'package:flutter/material.dart';
import 'package:otlob/core/utils/app_assets.dart';
import 'package:otlob/on_boarding_page.dart';
import 'package:onboarding/onboarding.dart';

class OnBoardingView extends StatelessWidget {
  const OnBoardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Onboarding(
        swipeableBody: [
          OnBoardingPage(
            imagePath: AppAssets.onBoardingOne,
            title: 'Select the Favorities Menu',
            description: 'Now eat well, don\'t leave the house,You can choose your favorite food only with one click',
          ),
          OnBoardingPage(
            imagePath: AppAssets.onBoardingTwo,
            title: 'Good food at a cheap price',
            description:
                'You can eat at expensive restaurants withaffordable price',
            onTap: () {
              Navigator.pushNamed(context, '/nav');
            },
          ),
        ],
        startIndex: 0,
        onPageChanges:
            (netDragDistance, pagesLength, currentIndex, slideDirection) {
              netDragDistance;
              pagesLength;
              currentIndex;
              slideDirection;
            },
        buildFooter:
            (
              context,
              netDragDistance,
              pagesLength,
              currentIndex,
              setIndex,
              slideDirection,
            ) {

              return Indicator<LinePainter>(
                painter: LinePainter(
                  currentPageIndex: 0,
                  pagesLength: pagesLength,
                  netDragPercent:
                      netDragDistance / MediaQuery.of(context).size.width,
                  lineWidth: 20,
                  translate: false,
                  slideDirection: slideDirection,
                ),
              );
            },

        animationInMilliseconds: 300,
      ),
    );
  }
}
