import '../../domain/entities/search_entity.dart';
import '../../domain/repository/city_search_repository.dart';
import 'city_search_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CitySearchCubit extends Cubit<CitySearchState> {
  CitySearchRepository citySearchRepository;

  CitySearchCubit({required this.citySearchRepository})
    : super(CitySearchInitialState());

  Future<void> searchCity(String cityName) async {
    try {
      emit(CitySearchLoadingState());
      List<SearchEntity> searchEntityList = await citySearchRepository
          .searchCity(cityName);
      emit(CitySearchLoadedState(searchEntityList: searchEntityList));
    } catch (error) {
      emit(CitySearchErrorState(message: error.toString()));
    }
  }
}
