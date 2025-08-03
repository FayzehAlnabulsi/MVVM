import 'dart:collection';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:from_ingredients_to_recipe/models/plant_model.dart';
import 'package:from_ingredients_to_recipe/models/user_model.dart';

class PlantModelView extends ChangeNotifier {
  Map<int, Plant> plants = HashMap();

  addPlant({required Plant plant}) {
    plants.putIfAbsent(plant.id!, () => plant);
    notifyListeners();
  }

  deletePlant({required int plantId}){
    plants.removeWhere((id,plant) => id == plantId);
    notifyListeners();
  }

 emptyPlants(){
    plants.clear();
    notifyListeners();
 }
}
