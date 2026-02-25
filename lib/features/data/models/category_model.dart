class CategoryModel {
  final String finleyCategory;
  final String finleyCategoryName;
  final double categorySpend;
  final String spendStatus;
  final double spendPercentage;
  final double spendRemaining;

  CategoryModel({
    required this.finleyCategory,
    required this.finleyCategoryName,
    required this.categorySpend,
    required this.spendStatus,
    required this.spendPercentage,
    required this.spendRemaining,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      finleyCategory: json['finleyCategory'],
      finleyCategoryName: json['finleyCategoryName'],
      categorySpend: (json['categorySpend'] ?? 0).toDouble(),
      spendStatus: json['spendStatus'] ?? 'UNDERSPENT',
      spendPercentage: (json['spendPercentage'] ?? 0).toDouble(),
      spendRemaining: (json['spendRemaining'] ?? 0).toDouble(),
    );
  }
}
