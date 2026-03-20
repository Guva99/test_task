import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'flats_local_data_source.dart';

class FlatsLocalDataSourceImpl implements FlatsLocalDataSource {
  const FlatsLocalDataSourceImpl();

  @override
  Future<String> loadFlatsJsonAndCache() async {
    final String jsonString = await rootBundle.loadString('assets/items.json');

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('FlatData', jsonString); // write-only cache
    print('CASHED:${prefs.getString('FlatData')}');
    return jsonString;
  }
}
