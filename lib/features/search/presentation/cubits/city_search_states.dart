import '../../domain/entities/search_entity.dart';

abstract class CitySearchState {}

class CitySearchInitialState extends CitySearchState {}

class CitySearchLoadingState extends CitySearchState {}

class CitySearchLoadedState extends CitySearchState {
  List<SearchEntity> searchEntityList;
  CitySearchLoadedState({required this.searchEntityList});
}

class CitySearchErrorState extends CitySearchState {
  String message;
  CitySearchErrorState({required this.message});
}
