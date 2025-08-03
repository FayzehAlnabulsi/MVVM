import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:from_ingredients_to_recipe/models/user_model.dart';

class UserViewModel extends ChangeNotifier {
  User user = User('susu', '1');

  void changeName({required String name}) {
    user.name = name;
    notifyListeners();
  }
}
