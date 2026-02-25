import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'features/data/repository/financial_repository.dart';
import 'features/bloc/financial_bloc.dart';
import 'features/presentation/screens/spending_screen.dart';

void main() {
  runApp(const FinleyApp());
}

class FinleyApp extends StatelessWidget {
  const FinleyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => FinancialBloc(FinancialRepository()),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: SpendingScreen(),
      ),
    );
  }
}
