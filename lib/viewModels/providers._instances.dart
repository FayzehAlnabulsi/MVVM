import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:from_ingredients_to_recipe/viewModels/plant_view_model.dart';
import 'package:from_ingredients_to_recipe/viewModels/user_view_model.dart';

final userProvider = ChangeNotifierProvider<UserViewModel>((ref) {
  return UserViewModel();
});

final plantProvider = ChangeNotifierProvider<PlantModelView>((ref) {
  return PlantModelView();
});
