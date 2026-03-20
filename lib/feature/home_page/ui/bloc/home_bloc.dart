import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:testov/feature/domain/entity/flat_data.dart';

import '../../../domain/use_case/usecase.dart';

part 'home_event.dart';

part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final HomeUseCase homeUseCase;

  HomeBloc(this.homeUseCase) : super(HomeInitial()) {
    on<GetDataEvent>(_getDataEvent);
    on<SortDataByPriceEvent>(_sortDataByPriceEvent);
  }

  Future<void> _getDataEvent(
      GetDataEvent event, Emitter<HomeState> emit) async {
    emit(HomeLoadingState());
    final data = await homeUseCase.getFlatsFromLocal();
    emit(HomeSuccessState(data));
  }


  Future<void> _sortDataByPriceEvent(
      SortDataByPriceEvent event, Emitter<HomeState> emit) async {
    if (state is! HomeSuccessState) return;

    final current = (state as HomeSuccessState).flatEntity;
    final sorted = current.toList()
      ..sort((a, b) {
        if (event.descending) {
          return b.price.compareTo(a.price);  
        }
        return a.price.compareTo(b.price);  
      });
    emit(HomeSuccessState(sorted));
  }
}
