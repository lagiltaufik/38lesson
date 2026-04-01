import 'package:dz38/domain/usecase/get_meal_usecase.dart';
import 'package:flutter/material.dart';

class MealsScreen extends StatelessWidget {
  const MealsScreen({super.key, required GetMealUsecase usecs})
    : _usecase = usecs;
  final GetMealUsecase _usecase;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: FutureBuilder(
          future: _usecase.getMeals(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return Center(
                child: CircularProgressIndicator.adaptive(),
              );
            }
            final list = snapshot.data;
            return Center(
              child: ListView.separated(
                itemBuilder: (context, index) {
                  final item = list![index];
                  return Container(
                    child: Column(
                      children: [
                        Text("name: ${item.name}"),
                        Text("rating: ${item.rating}"),
                      ],
                    ),
                  );
                },
                separatorBuilder: (context, index) => SizedBox(
                  height: 10,
                ),
                itemCount: list!.length,
              ),
            );
          },
        ),
      ),
    );
  }
}
