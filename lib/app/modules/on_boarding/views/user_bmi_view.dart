import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:mfa_fitness_app/app/services/colors.dart';
import 'package:mfa_fitness_app/app/services/responsive_size.dart';
import 'package:mfa_fitness_app/app/services/text_style_util.dart';

class UserBmiView extends GetView {
  const UserBmiView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          height: 232.kh,
          width: 343.kh,
          child: Stack(
            fit: StackFit.passthrough,
            alignment: Alignment.center,
            children: [
              Image.asset(
                "assets/images/bmi_indicator.png",
                fit: BoxFit.fitHeight,
              ),
              Positioned(
                bottom: 110.kh,
                child: Center(
                  child: Column(
                    children: [
                      "bmi".toUpperCase().textS16W500(
                            16.kh,
                            color: ColorUtil.kSubTitleTextColor,
                          ),
                      Text(
                        "22.5",
                        style: TextStyleUtil.kText48_6(
                            fontWeight: FontWeight.w400),
                      )
                    ],
                  ),
                ),
              ),
              Positioned(
                bottom: 50.kh,
                child: Center(
                  child: Row(
                    children: [
                      Text(
                        "Your bmi is".toUpperCase(),
                        style: TextStyleUtil.textPFDinTextCompProStyleS40W500(
                            color: ColorUtil.kBlack),
                      ),
                      10.kwidthBox,
                      Text(
                        "normal".toUpperCase(),
                        style: TextStyleUtil.textPFDinTextCompProStyleS40W500(
                            color: ColorUtil.kGreenAccent3),
                      )
                    ],
                  ),
                ),
              ),
              Positioned(
                bottom: 20.kh,
                child: Center(
                  child: Text(
                    '''BMI (Body Mass Index) is a a value derived 
from the height and weight of an individual''',
                    style: TextStyleUtil.kText14_4(
                        color: ColorUtil.kSubTitleTextColor),
                  ),
                ),
              )
            ],
          ),
        ),
      ],
    );
  }
}
