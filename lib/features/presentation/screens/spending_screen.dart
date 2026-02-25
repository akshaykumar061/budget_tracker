import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';

import 'package:flutter_application/core/constants/app_spacing.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_strings.dart';
import '../../data/models/category_model.dart';
import '../../bloc/financial_bloc.dart';
import '../../bloc/financial_event.dart';
import '../../bloc/financial_state.dart';
import '../widgets/category_card.dart';
import '../widgets/category_detail_sheet.dart';
import '../widgets/green_empty_card.dart';
import '../widgets/top_app_bar.dart';

class SpendingScreen extends StatefulWidget {
  const SpendingScreen({super.key});

  @override
  _SpendingScreenState createState() => _SpendingScreenState();
}

class _SpendingScreenState extends State<SpendingScreen> {
  static const List<String> _tabNames = [
    AppStrings.home,
    AppStrings.finleyAI,
    AppStrings.spending,
    AppStrings.meetCoach
  ];

  @override
  void initState() {
    super.initState();
    context.read<FinancialBloc>().add(LoadFinancialData());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.padding16,
          vertical: AppDimensions.padding10,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const GreenEmptyCard(),
            AppSpacing.height40,
            _buildCategorySection(),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  PreferredSize _buildAppBar() {
    return PreferredSize(
      preferredSize: const Size.fromHeight(AppDimensions.appBarHeight),
      child: TopAppBar(
        onLockPressed: () => _showComingSoonSnackbar(AppStrings.lock),
        onCopyPressed: () => _showComingSoonSnackbar(AppStrings.copy),
        onSharePressed: () => _showComingSoonSnackbar(AppStrings.share),
      ),
    );
  }

  Widget _buildCategorySection() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppDimensions.radius12),
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: AppColors.grey.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(AppDimensions.padding16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(vertical: AppDimensions.padding4),
            child: Text(
              AppStrings.spendingByCategory,
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 20,
                fontFamily: "Serif",
              ),
            ),
          ),
          AppSpacing.height16,
          _buildCategoryGrid(),
        ],
      ),
    );
  }

  Widget _buildCategoryGrid() {
    return BlocBuilder<FinancialBloc, FinancialState>(
      builder: (context, state) {
        if (state is FinancialLoading) {
          return _buildShimmerGrid();
        } else if (state is FinancialLoaded) {
          return _buildLoadedGrid(state.categories);
        } else if (state is FinancialError) {
          return Center(child: Text(state.message));
        }
        return Container();
      },
    );
  }

  Widget _buildShimmerGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 12,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        childAspectRatio: 0.70,
        crossAxisSpacing: AppDimensions.width4,
        mainAxisSpacing: AppDimensions.height12,
      ),
      itemBuilder: (ctx, idx) {
        return Shimmer.fromColors(
          baseColor: AppColors.grey300!,
          highlightColor: Colors.grey[100]!,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: AppDimensions.width50,
                height: AppDimensions.height12,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(AppDimensions.radius4),
                ),
              ),
              AppSpacing.height6,
              CircleAvatar(
                radius: AppDimensions.circularRadius28,
                backgroundColor: AppColors.white,
              ),
              AppSpacing.height4,
              Container(
                width: AppDimensions.width60,
                height: AppDimensions.height10,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(AppDimensions.radius4),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildLoadedGrid(List<CategoryModel> categories) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: categories.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        childAspectRatio: 0.70,
        crossAxisSpacing: AppDimensions.width4,
        mainAxisSpacing: AppDimensions.height12,
      ),
      itemBuilder: (ctx, idx) {
        final category = categories[idx];
        return CategoryCard(
          category: category,
          onTap: () => _showCategoryDetails(context, category),
        );
      },
    );
  }

  Widget _buildBottomNavigationBar() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border(top: BorderSide(color: AppColors.grey300!)),
      ),
      child: BottomNavigationBar(
        backgroundColor: AppColors.white,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.green700,
        unselectedItemColor: AppColors.black26,
        selectedFontSize: 14,
        unselectedFontSize: 11,
        currentIndex: 2,
        iconSize: AppDimensions.iconSize30,
        onTap: _onBottomNavTap,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: AppStrings.home,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.flash_on_outlined),
            label: AppStrings.finleyAI,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.pie_chart),
            label: AppStrings.spending,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_outlined),
            label: AppStrings.meetCoach,
          ),
        ],
      ),
    );
  }

  void _onBottomNavTap(int index) {
    if (index != 2) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.info_outline, color: Colors.white, size: 20),
              AppSpacing.width12,
              Expanded(
                child: Text(
                  '${_tabNames[index]} ${AppStrings.featureComingSoon}',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          backgroundColor: AppColors.blueGrey800,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.radius10),
          ),
          margin: const EdgeInsets.all(AppDimensions.padding16),
          duration: const Duration(seconds: 2),
          action: SnackBarAction(
            label: AppStrings.ok,
            textColor: AppColors.green300,
            onPressed: () {
              ScaffoldMessenger.of(context).hideCurrentSnackBar();
            },
          ),
        ),
      );
    }
  }

  void _showComingSoonSnackbar(String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature ${AppStrings.featureComingSoon}'),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radius8),
        ),
        margin: const EdgeInsets.all(AppDimensions.padding16),
      ),
    );
  }

  void _showCategoryDetails(BuildContext context, CategoryModel category) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: true,
      enableDrag: true,
      backgroundColor: Colors.transparent,
      transitionAnimationController: AnimationController(
        vsync: Navigator.of(context),
        duration: const Duration(milliseconds: 500),
        reverseDuration: const Duration(milliseconds: 400),
      ),
      builder: (BuildContext context) =>
          CategoryDetailSheet(category: category),
    );
  }
}
