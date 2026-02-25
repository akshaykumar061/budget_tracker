import 'package:flutter/material.dart';

import 'package:flutter_application/core/constants/app_strings.dart';

import 'app_colors.dart';

class CategoryConstants {
  static const Map<String, String> categoryNameMap = {
    "HOUSING_AND_UTILITIES": "Housing",
    "EDUCATION_AND_CHILDCARE": "Education",
    "TRANSPORTATION": "Transportation",
    "HEALTHCARE_AND_MEDICAL": "Healthcare",
    "INSURANCE": "Insurance",
    "LOANS_AND_CREDIT_CARDS": "Loans",
    "GROCERIES": "Groceries",
    "ENTERTAINMENT": "Entertainment",
    "DINING_OUT": "Dining Out",
    "SHOPPING": "Shopping",
    "MISCELLANEOUS": "Misc",
    "TRAVEL": "Travel",
  };
  
  static const Map<String, String> categoryShortNameMap = {
    "HOUSING_AND_UTILITIES": "HOUSING",
    "EDUCATION_AND_CHILDCARE": "EDUCATION",
    "TRANSPORTATION": "TRANSPORT",
    "HEALTHCARE_AND_MEDICAL": "HEALTHCARE",
    "INSURANCE": "INSURANCE",
    "LOANS_AND_CREDIT_CARDS": "LOANS",
    "GROCERIES": "GROCERIES",
    "ENTERTAINMENT": "ENTERTAIN",
    "DINING_OUT": "DINING OUT",
    "SHOPPING": "SHOPPING",
    "MISCELLANEOUS": "MISC",
    "TRAVEL": "TRAVEL",
  };

  static IconData getCategoryIcon(String key) {
    switch (key) {
      case "HOUSING_AND_UTILITIES":
        return Icons.house_sharp;
      case "EDUCATION_AND_CHILDCARE":
        return Icons.school_outlined;
      case "TRANSPORTATION":
        return Icons.directions_car;
      case "HEALTHCARE_AND_MEDICAL":
        return Icons.local_hospital;
      case "INSURANCE":
        return Icons.security;
      case "LOANS_AND_CREDIT_CARDS":
        return Icons.credit_card;
      case "GROCERIES":
        return Icons.shopping_basket;
      case "ENTERTAINMENT":
        return Icons.celebration;
      case "DINING_OUT":
        return Icons.restaurant_menu;
      case "SHOPPING":
        return Icons.shopping_bag;
      case "MISCELLANEOUS":
        return Icons.tune;
      case "TRAVEL":
        return Icons.flight;
      default:
        return Icons.circle;
    }
  }

  static Color getCategoryColor(String key) {
    switch (key) {
      case "HOUSING_AND_UTILITIES":
        return AppColors.deepPurple;
      case "EDUCATION_AND_CHILDCARE":
        return AppColors.blue;
      case "TRANSPORTATION":
        return AppColors.redAccent;
      case "HEALTHCARE_AND_MEDICAL":
        return AppColors.teal;
      case "INSURANCE":
        return AppColors.orange;
      case "LOANS_AND_CREDIT_CARDS":
        return AppColors.amber;
      case "GROCERIES":
        return AppColors.green;
      case "ENTERTAINMENT":
        return AppColors.red;
      case "DINING_OUT":
        return AppColors.brown;
      case "SHOPPING":
        return AppColors.red;
      case "MISCELLANEOUS":
        return AppColors.blueGrey;
      case "TRAVEL":
        return AppColors.indigoAccent;
      default:
        return AppColors.grey;
    }
  }
  
  static Color getRingColor(String status) {
    switch (status.toLowerCase()) {
      case 'over_spent':
        return AppColors.statusRed;
      case 'over_threshold_spent':
        return AppColors.statusYellow;
      default:
        return AppColors.statusGreen;
    }
  }
  
  static String getStatusText(String status) {
    if (status.toLowerCase() == 'over_spent') {
      return AppStrings.overBudget;
    } else if (status.toLowerCase() == 'over_threshold_spent') {
      return AppStrings.approachingLimit;
    } else {
      return AppStrings.underBudget;
    }
  }
}
