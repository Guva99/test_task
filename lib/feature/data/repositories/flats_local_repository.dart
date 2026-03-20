import 'package:testov/feature/data/models/flat_local_model.dart';
import 'package:testov/feature/data/datasources/local/flats_local_data_source.dart';
import 'package:testov/feature/domain/entity/flat_data.dart';
import 'package:testov/feature/domain/repositories/flats_repository.dart';

class FlatsLocalRepository implements FlatsRepository {
  final FlatsLocalDataSource localDataSource;

  const FlatsLocalRepository({required this.localDataSource});

  @override
  Future<List<FlatEntity>> getFlatsFromLocal() async {
    final String jsonString = await localDataSource.loadFlatsJsonAndCache();
    return FlatLocalModel.listFromJson(jsonString);
  }
}
