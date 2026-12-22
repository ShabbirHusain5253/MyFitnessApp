import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:mfa_fitness_app/app/services/colors.dart';
import 'package:mfa_fitness_app/app/services/custom_button.dart';
import 'package:mfa_fitness_app/app/services/responsive_size.dart';
import 'package:mfa_fitness_app/app/services/text_style_util.dart';

class UserGenderView extends GetView {
  const UserGenderView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 40.kh,
        ),
        Text(
          "What is your gender?".toUpperCase(),
          style: TextStyleUtil.textPFDinTextCompProStyleS40W500(
              color: ColorUtil.kTitleTextColor),
        ),
        32.kheightBox,
        Text(
          "Choose what you identify yourself as",
          style: TextStyleUtil.textInterStyleS16W400(
              color: ColorUtil.kSubTitleTextColor),
        ),
        16.kheightBox,
        CustomButton(
          width: double.maxFinite,
          isBorder: true,
          borderColor: ColorUtil.kBrandSecondary4,
          color: ColorUtil.kBackground,
          labelColor: ColorUtil.kSubTitleTextColor,
          onPressed: () {},
          child: Row(
            children: [
              Image.asset(
                'assets/images/material-symbols_male.png',
                fit: BoxFit.cover,
              ),
              10.kwidthBox,
              Text(
                "Male",
                style: TextStyleUtil.textInterStyleS16(
                    color: ColorUtil.kBrandSecondary4,
                    fontWeight: FontWeight.w400),
              ),
            ],
          ).marginOnly(left: 16.kw),
        ),
        16.kheightBox,
        CustomButton(
          width: double.maxFinite,
          color: ColorUtil.kBackground,
          labelColor: ColorUtil.kSubTitleTextColor,
          onPressed: () {},
          child: Row(
            children: [
              Image.asset(
                'assets/images/material-symbols_female.png',
                fit: BoxFit.cover,
              ),
              10.kwidthBox,
              Text(
                "Female",
                style: TextStyleUtil.textInterStyleS16(
                    color: ColorUtil.kTitleTextColor,
                    fontWeight: FontWeight.w400),
              ),
            ],
          ).marginOnly(left: 16.kw),
        ),
        16.kheightBox,
        CustomButton(
          width: double.maxFinite,
          color: ColorUtil.kBackground,
          labelColor: ColorUtil.kSubTitleTextColor,
          onPressed: () {},
          child: Row(
            children: [
              Image.asset(
                'assets/images/equal-line.png',
                fit: BoxFit.cover,
              ),
              10.kwidthBox,
              Text(
                "Prefer not to say",
                style: TextStyleUtil.textInterStyleS16(
                    color: ColorUtil.kTitleTextColor,
                    fontWeight: FontWeight.w500),
              ),
            ],
          ).marginOnly(left: 16.kw),
        ),
      ],
    );
  }
}
