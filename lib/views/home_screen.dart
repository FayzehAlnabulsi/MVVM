import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:from_ingredients_to_recipe/res/app_colors.dart';
import 'package:from_ingredients_to_recipe/res/app_widgets/app_bar.dart';
import 'package:from_ingredients_to_recipe/res/app_widgets/app_text.dart';
import '../models/plant_model.dart';
import '../viewModels/providers._instances.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Consumer(builder: (context, ref, child) {
      return Scaffold(
          appBar: AppCustomBar(
            backgroundColor: AppColor.gry,
          ),
          body: Column(
            children: [
              AppText(
                  text: ref.watch(plantProvider).plants[2]?.name ?? 'empty',
                  fontSize: 20),
              Row(
                children: [
                  ElevatedButton(
                      onPressed: () {
                        ref
                            .read(plantProvider)
                            .addPlant(plant: Plant(id: 2, name: 'Fulla'));
                      },
                      child: Text('add')),
                  ElevatedButton(
                      onPressed: () {
                        ref.read(plantProvider).deletePlant(plantId: 2);
                      },
                      child: Text('delete'))
                ],
              )
            ],
          ));
    });
  }
}
