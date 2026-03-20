import 'package:testov/feature/domain/entity/flat_data.dart';
import 'package:testov/feature/domain/repositories/flats_repository.dart';

class HomeUseCase {
  final FlatsRepository flatsRepository;

  const HomeUseCase({required this.flatsRepository});

  Future<List<FlatEntity>> getFlatsFromLocal() async {
    return flatsRepository.getFlatsFromLocal();
  }
}