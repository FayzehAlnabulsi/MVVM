import 'package:flutter/cupertino.dart';
import 'package:from_ingredients_to_recipe/res/app_colors.dart';

class AppText extends StatelessWidget {
  final String text;
  final double? fontSize;
  final Color? color;
  final TextAlign? align;
  final FontWeight? fontWeight;
  final String? fontFamily;
  final TextDirection? textDirection;
  final TextDecoration? textDecoration;

  const AppText(
      {super.key,
      required this.text,
      this.fontSize,
      this.color,
      this.align,
      this.fontWeight,
      this.fontFamily,
      this.textDirection,
      this.textDecoration});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: align,
      textDirection: textDirection,
      style: TextStyle(
          fontSize: fontSize,
          color: color ?? AppColor.textColor,
          fontFamily: fontFamily,
          fontWeight: fontWeight,
          decoration: textDecoration ?? TextDecoration.none),
    );
  }
}
