import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';

class GreenEmptyCard extends StatelessWidget {
  const GreenEmptyCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: double.infinity,
          height: 290,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        Positioned(
          top: 18,
          left: 0,
          right: 0,
          child: Container(
            margin: const EdgeInsets.only(left: 5, right: 5),
            width: double.infinity,
            height: 295,
            decoration: const BoxDecoration(
              color: AppColors.greenCard,
            ),
            child: const Center(
              child: Text(
                AppStrings.keepThisEmpty,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
