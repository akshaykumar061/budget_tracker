import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/category_model.dart';

class FinancialRepository {
  Future<List<CategoryModel>> fetchCategories() async {
    await Future.delayed(Duration(milliseconds: 800));
    final data = await rootBundle.loadString('assets/sample_response.json');
    final List<dynamic> jsonList = json.decode(data);
    return jsonList.map((e) => CategoryModel.fromJson(e)).toList();
  }
}
