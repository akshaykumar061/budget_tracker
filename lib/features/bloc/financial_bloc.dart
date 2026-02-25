import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/repository/financial_repository.dart';

import 'financial_event.dart';
import 'financial_state.dart';

class FinancialBloc extends Bloc<FinancialEvent, FinancialState> {
  final FinancialRepository repository;

  FinancialBloc(this.repository) : super(FinancialLoading()) {
    on<LoadFinancialData>((event, emit) async {
      emit(FinancialLoading());
      try {
        final data = await repository.fetchCategories();
        emit(FinancialLoaded(data));
      } catch (e) {
        emit(FinancialError('Failed to load data.'));
      }
    });
  }
}
