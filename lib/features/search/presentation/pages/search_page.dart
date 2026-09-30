import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/features/search/presentation/cubits/city_search_cubit.dart';

import '../cubits/city_search_states.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage>
    with AutomaticKeepAliveClientMixin {
  final TextEditingController cityController = TextEditingController();

  Timer? debounce;

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Search city",
          style: TextStyle(fontSize: 24, color: Theme.of(context).primaryColor),
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.symmetric(horizontal: 20, vertical: 20),

            child: TextField(
              onChanged: (value) {
                if (debounce?.isActive ?? false) {
                  debounce!.cancel();
                }

                debounce = Timer(const Duration(milliseconds: 500), () {
                  if (value.trim().isNotEmpty) {
                    callSearchCityName(value);
                  }
                });
              },
              decoration: InputDecoration(
                hintText: "Search for cities",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: const Color(0xff2B3445),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            // child: TextField(
            //   onChanged: (value) {
            //     if (debounce?.isActive ?? false) {
            //       debounce!.cancel();
            //     }

            //     debounce = Timer(const Duration(milliseconds: 500), () {
            //       if (value.trim().isNotEmpty) {
            //         callSearchCityName(value);
            //       }
            //     });
            //   },

            //   decoration: InputDecoration(
            //     border: OutlineInputBorder(
            //       borderSide: BorderSide(
            //         color: Theme.of(context).colorScheme.surface.withAlpha(60),
            //         width: 0.5,
            //       ),

            //       borderRadius: BorderRadius.all(Radius.circular(30.0)),
            //     ),
            //     contentPadding: EdgeInsets.all(10),
            //     hintText: "Type city",
            //     hintStyle: TextStyle(
            //       color: Theme.of(context).colorScheme.primary.withAlpha(50),
            //     ),
            //     prefixIcon: Icon(
            //       Icons.search,
            //       color: Theme.of(context).colorScheme.primary.withAlpha(50),
            //       size: 20,
            //     ),
            //   ),
            // ),
          ),

          Expanded(
            child: BlocBuilder<CitySearchCubit, CitySearchState>(
              builder: (context, state) {
                if (state is CitySearchLoadingState) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is CitySearchLoadedState) {
                  return ListView.builder(
                    itemCount: state.searchEntityList.length,

                    itemBuilder: (context, index) {
                      var searchCityItem = state.searchEntityList[index];
                      // return ListTile(
                      //   title: Text(city.name.toString()),

                      //   subtitle: Text(city.country.toString()),
                      //   onTap: () {
                      //     cityController.clear();
                      //     Navigator.pop(context, city);
                      //   },
                      // );

                      return GestureDetector(
                        onTap: () {
                          cityController.clear();
                          Navigator.pop(context, searchCityItem);
                        },

                        child: Container(
                          padding: const EdgeInsets.all(18),
                          margin: EdgeInsets.symmetric(horizontal: 20),

                          decoration: BoxDecoration(
                            color: const Color(0xff2B3445),
                            borderRadius: BorderRadius.circular(22),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      searchCityItem.name ?? "",
                                      style: const TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),

                                    const SizedBox(height: 6),

                                    Text(
                                      searchCityItem.country ?? "",
                                      style: TextStyle(
                                        color: Colors.grey.shade400,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                } else if (state is CitySearchErrorState) {
                  return Center(child: Text(state.message));
                }

                return const SizedBox();
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;

  void callSearchCityName(String cityName) {
    CitySearchCubit citySearchCubit = context.read<CitySearchCubit>();
    citySearchCubit.searchCity(cityName);
  }
}
