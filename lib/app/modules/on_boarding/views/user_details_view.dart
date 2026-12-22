import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:mfa_fitness_app/app/components/custom_text_field.dart';
import 'package:mfa_fitness_app/app/modules/on_boarding/controllers/on_boarding_controller.dart';
import 'package:mfa_fitness_app/app/services/colors.dart';
import 'package:mfa_fitness_app/app/services/responsive_size.dart';
import 'package:mfa_fitness_app/app/services/text_style_util.dart';

class UserDetailsView extends GetView<OnBoardingController> {
  const UserDetailsView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 40.kh,
        ),
        Text(
          "LET'S GET STARTED",
          style: TextStyleUtil.textPFDinTextCompProStyleS40W500(
              color: ColorUtil.kTitleTextColor),
        ),
        Text(
          "We want to know you and yours goals better to create workout plans for you.",
          style: TextStyleUtil.textInterStyleS16W400(
              color: ColorUtil.kSubTitleTextColor),
        ),
        40.kheightBox,
        Center(
          child: Stack(
            children: [
              Image.asset(
                "assets/images/avatar.png",
                fit: BoxFit.cover,
              ),
              Positioned(
                bottom: 5.kw,
                right: 5.kh,
                child: Container(
                  height: 30.kh,
                  width: 30.kh,
                  padding: EdgeInsets.all(5.kh),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20.kh),
                    border: Border.all(
                      width: 2.kw,
                      color: ColorUtil.kTFBorderColor,
                    ),
                    color: Colors.white,
                  ),
                  child: Image.asset(
                    "assets/images/edit-fill.png",
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ],
          ),
        ),
        44.kheightBox,
        CustomTextField(
          title: "Name",
          hint: "Enter your name",
          controller: controller.userNameController,
          onChanged: (value) {
            controller.username = value!;
          },
        ),
      ],
    );
  }
}
