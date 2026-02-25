import 'package:flutter/material.dart';

import 'package:percent_indicator/circular_percent_indicator.dart';

import 'package:flutter_application/core/constants/app_spacing.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/category_constants.dart';
import '../../../core/constants/string_utils.dart';
import '../../data/models/category_model.dart';

class CategoryCard extends StatelessWidget {
  final CategoryModel category;
  final VoidCallback onTap;

  const CategoryCard({
    super.key,
    required this.category,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final ringColor = CategoryConstants.getRingColor(category.spendStatus);
    final percent = (category.spendPercentage / 100).clamp(0, 1.0);

    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            StringUtils.capitalizeFirstLetter(
              CategoryConstants.categoryShortNameMap[category.finleyCategory] ??
                  category.finleyCategoryName,
            ),
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 12,
              // ignore: deprecated_member_use
              color: AppColors.black.withOpacity(0.7),
            ),
          ),
          AppSpacing.height8,
          CircularPercentIndicator(
            radius: AppDimensions.circularRadius28,
            lineWidth: AppDimensions.lineWidth4,
            percent: percent.toDouble(),
            // ignore: deprecated_member_use
            backgroundColor: AppColors.grey.withOpacity(0.18),
            progressColor: ringColor,
            center: Icon(
              CategoryConstants.getCategoryIcon(category.finleyCategory),
              color: CategoryConstants.getCategoryColor(category.finleyCategory),
              size: AppDimensions.iconSize32,
            ),
            animation: true,
            animateFromLastPercent: true,
          ),
          AppSpacing.height2,
          SizedBox(
            height: AppDimensions.height24,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                _getRemainingText(),
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: category.spendRemaining < 0 ? ringColor : AppColors.grey700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getRemainingText() {
    if (category.spendRemaining < 0) {
      return '${StringUtils.formatCurrency(category.spendRemaining.abs())} over limit';
    }
    return '${StringUtils.formatCurrency(category.spendRemaining)} left';
  }
}
