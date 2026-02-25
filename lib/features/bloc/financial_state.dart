import 'package:equatable/equatable.dart';

import '../data/models/category_model.dart';

abstract class FinancialState extends Equatable {
  @override
  List<Object?> get props => [];
}

class FinancialLoading extends FinancialState {}

class FinancialLoaded extends FinancialState {
  final List<CategoryModel> categories;
  FinancialLoaded(this.categories);
}

class FinancialError extends FinancialState {
  final String message;
  FinancialError(this.message);
}
