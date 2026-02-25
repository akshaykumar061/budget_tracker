import 'package:flutter/material.dart';

import 'package:flutter_application/core/constants/app_spacing.dart';
import 'package:flutter_application/core/constants/string_utils.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/category_constants.dart';
import '../../data/models/category_model.dart';

class CategoryDetailSheet extends StatelessWidget {
  final CategoryModel category;

  const CategoryDetailSheet({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final limit = category.categorySpend + category.spendRemaining;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOutCubic,
      tween: Tween(begin: 1.0, end: 0.0),
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(0, value * 300),
          child: Opacity(
            opacity: 1.0 - (value * 0.5),
            child: child,
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: isDarkMode ? AppColors.grey900 : AppColors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(AppDimensions.radius24),
            topRight: Radius.circular(AppDimensions.radius24),
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withOpacity(0.3),
              blurRadius: 15,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildDragHandle(),
            Padding(
              padding: const EdgeInsets.all(AppDimensions.padding24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(isDarkMode),
                  AppSpacing.height24,
                  const Divider(),
                  AppSpacing.height16,
                  _buildDetailsSection(limit, isDarkMode),
                  AppSpacing.height20,
                  _buildProgressSection(),
                  AppSpacing.height24,
                  _buildCloseButton(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDragHandle() {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      margin: const EdgeInsets.only(top: AppDimensions.padding12),
      width: AppDimensions.width40,
      height: AppDimensions.height4,
      decoration: BoxDecoration(
        color: AppColors.grey400,
        borderRadius: BorderRadius.circular(AppDimensions.radius24),
      ),
    );
  }

  Widget _buildHeader(bool isDarkMode) {
    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeOut,
      tween: Tween(begin: 50.0, end: 0.0),
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(0, value),
          child: Opacity(
            opacity: 1.0 - (value / 50),
            child: child,
          ),
        );
      },
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(AppDimensions.padding12),
            decoration: BoxDecoration(
              color: CategoryConstants.getCategoryColor(category.finleyCategory)
                  // ignore: deprecated_member_use
                  .withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppDimensions.radius12),
            ),
            child: Icon(
              CategoryConstants.getCategoryIcon(category.finleyCategory),
              color: CategoryConstants.getCategoryColor(category.finleyCategory),
              size: AppDimensions.iconSize32,
            ),
          ),
          AppSpacing.width16,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  CategoryConstants.categoryNameMap[category.finleyCategory] ??
                      category.finleyCategoryName,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                AppSpacing.height4,
                Text(
                  CategoryConstants.getStatusText(category.spendStatus),
                  style: TextStyle(
                    fontSize: 14,
                    color: CategoryConstants.getRingColor(category.spendStatus),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailsSection(double limit, bool isDarkMode) {
    return Column(
      children: [
        _buildDetailRow(
          AppStrings.amountSpent,
          StringUtils.formatCurrency(category.categorySpend),
          Icons.trending_up,
          isDarkMode,
        ),
        AppSpacing.height12,
        _buildDetailRow(
          AppStrings.budgetLimit,
          StringUtils.formatCurrency(limit),
          Icons.account_balance_wallet,
          isDarkMode,
        ),
        AppSpacing.height12,
        _buildDetailRow(
          AppStrings.remaining,
          StringUtils.formatCurrency(category.spendRemaining),
          Icons.savings,
          isDarkMode,
        ),
      ],
    );
  }

  Widget _buildDetailRow(String label, String value, IconData icon, bool isDarkMode) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(AppDimensions.padding8),
          decoration: BoxDecoration(
            color: isDarkMode ? AppColors.grey800 : Colors.grey[100],
            borderRadius: BorderRadius.circular(AppDimensions.radius8),
          ),
          child: Icon(icon, size: AppDimensions.iconSize20, color: AppColors.green700),
        ),
        AppSpacing.width12,
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 15,
              color: AppColors.grey600,
            ),
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildProgressSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              AppStrings.budgetUsage,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              StringUtils.formatPercentage(category.spendPercentage),
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: CategoryConstants.getRingColor(category.spendStatus),
              ),
            ),
          ],
        ),
        AppSpacing.height8,
        ClipRRect(
          borderRadius: BorderRadius.circular(AppDimensions.radius8),
          child: LinearProgressIndicator(
            value: (category.spendPercentage / 100).clamp(0, 1.0),
            backgroundColor: AppColors.grey.withOpacity(0.2),
            color: CategoryConstants.getRingColor(category.spendStatus),
            minHeight: 8,
          ),
        ),
      ],
    );
  }

  Widget _buildCloseButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () => Navigator.pop(context),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.green700,
          padding: const EdgeInsets.symmetric(vertical: AppDimensions.padding16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.radius12),
          ),
        ),
        child: const Text(
          AppStrings.close,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.white,
          ),
        ),
      ),
    );
  }
}
