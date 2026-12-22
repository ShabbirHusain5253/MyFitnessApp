import 'package:flutter/material.dart';
import 'hexColorToFlutterColor.dart';

extension ColorUtil on BuildContext {
  Color dynamicColor({required int light, required int dark}) {
    return (Theme.of(this).brightness == Brightness.light)
        ? Color(light)
        : Color(dark);
  }

  Color dynamicColour({required Color light, required Color dark}) {
    return (Theme.of(this).brightness == Brightness.light) ? light : dark;
  }

  Color get brandColor1 =>
      dynamicColour(light: HexColor("#5D48D0"), dark: HexColor("#000000"));

  Color get brandColor2 =>
      dynamicColour(light: HexColor("#8032A8"), dark: HexColor("#000000"));

  static Color get kBackground => const Color(0XFFF6F6F6);
  static Color get kWhite => const Color(0xFFFFFFFF);
  static Color get kBlack => const Color(0xFF000000);

  static Color get kTitleTextColor => Colors.black;
  static Color get kSubTitleTextColor => const Color(0xFF808080);
  static Color get kBrandNeutral4 => const Color(0xFF808080);
  static Color get kBrandNeutral5 => const Color(0xFF121616);
  static Color get kBrandSecondary4 => const Color(0xFF12B3A6);
  static Color get kGreenAccent3 => const Color(0xFF0AB86D);
  static Color get kRedAccent4 => const Color(0xFFD6052F);

  static Color get kActiveDot => const Color(0xFF000000);
  static Color get kInActiveDot => const Color(0xFFDDDDDD);
  static Color get kNotActive => const Color(0xFFDDDDDD);

  static Color get kButtonColor => const Color(0xFFFF0000);

  static Color get kcPrimaryColor => const Color(0xFFFF0000);
  static Color get kcMediumGreyColor => const Color(0xFFFFCCCC);
  static Color get kBrandPrimary2 => const Color(0xFFFFCCCC);

  static Color get kTFBorderColor => const Color(0xFFDDDDDD);
}
