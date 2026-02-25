import 'package:equatable/equatable.dart';

abstract class FinancialEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadFinancialData extends FinancialEvent {}
