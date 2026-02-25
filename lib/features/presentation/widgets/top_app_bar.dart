import 'package:flutter/material.dart';

import 'package:flutter_application/core/constants/app_spacing.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_strings.dart';


class TopAppBar extends StatelessWidget {
  final VoidCallback onLockPressed;
  final VoidCallback onCopyPressed;
  final VoidCallback onSharePressed;

  const TopAppBar({
    super.key,
    required this.onLockPressed,
    required this.onCopyPressed,
    required this.onSharePressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppDimensions.padding20,
        AppDimensions.padding36,
        AppDimensions.padding20,
        0,
      ),
      color: AppColors.background,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              _buildIconButton(Icons.lock_outline, AppStrings.lock, onLockPressed),
              _buildIconButton(Icons.content_copy_outlined, AppStrings.copy, onCopyPressed),
              _buildIconButton(Icons.ios_share_rounded, AppStrings.share, onSharePressed),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Icon(Icons.stars_outlined, size: AppDimensions.iconSize35, color: Colors.green),
              AppSpacing.width10,
              const Text(
                AppStrings.hiUser,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  fontFamily: "Serif",
                ),
              ),
              const Spacer(),
              Row(
                children: [
                  CircleAvatar(
                    radius: AppDimensions.circularRadius16,
                    backgroundColor: AppColors.white54,
                    child: const Icon(
                      Icons.notifications_none_outlined,
                      color: AppColors.black,
                    ),
                  ),
                  AppSpacing.width12,
                  CircleAvatar(
                    radius: AppDimensions.circularRadius16,
                    backgroundColor: AppColors.white60,
                    child: const Icon(
                      Icons.person_2_outlined,
                      color: AppColors.black,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildIconButton(IconData icon, String label, VoidCallback onPressed) {
    return IconButton(
      icon: Icon(icon, size: AppDimensions.iconSize20),
      color: AppColors.grey600,
      constraints: const BoxConstraints(),
      onPressed: onPressed,
    );
  }
}
