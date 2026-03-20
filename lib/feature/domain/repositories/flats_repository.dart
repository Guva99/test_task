import 'package:testov/feature/domain/entity/flat_data.dart';

abstract class FlatsRepository {
  Future<List<FlatEntity>> getFlatsFromLocal();
}