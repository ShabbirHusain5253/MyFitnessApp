import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:mfa_fitness_app/app/constants/image_constant.dart';
import 'package:mfa_fitness_app/app/constants/string_constant.dart';
import 'package:mfa_fitness_app/app/routes/app_pages.dart';
import 'package:mfa_fitness_app/app/services/colors.dart';
import 'package:mfa_fitness_app/app/services/custom_button.dart';
import 'package:mfa_fitness_app/app/services/responsive_size.dart';
import 'package:mfa_fitness_app/app/services/text_style_util.dart';

import '../controllers/welcome_controller.dart';

class WelcomeView extends GetView<WelcomeController> {
  const WelcomeView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(
        () => Column(
          children: [
            SizedBox(
              height: 600.kh,
              child: PageView(
                controller: controller.pageController,
                onPageChanged: (value) {
                  controller.pageCount.value = value;
                },
                children: [
                  _page(ImageConstant.welcomeImg),
                  _page(ImageConstant.welcomeImg),
                  _page(ImageConstant.welcomeImg),
                ],
              ),
            ),
            Container(
              height: 60.kh,
              width: double.maxFinite,
              padding: EdgeInsets.only(top: 10.kh, bottom: 10.kh),
              child: DotsIndicator(
                position: controller.pageCount.value,
                mainAxisAlignment: MainAxisAlignment.center,
                dotsCount: 3,
                decorator: DotsDecorator(
                  color: ColorUtil.kInActiveDot,
                  size: Size(40.0.kw, 4.0.kh),
                  activeSize: Size(40.0.kw, 4.0.kh),
                  activeColor: ColorUtil.kActiveDot,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(0),
                  ),
                  activeShape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(0),
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(
                left: 16.kh,
                right: 16.kh,
              ),
              child: CustomButton(
                onPressed: () {},
                label: "Browse as guest",
                color: ColorUtil.kButtonColor,
                labelColor: ColorUtil.kWhite,
                width: double.maxFinite,
              ),
            ),
            SizedBox(
              height: 20.kh,
            ),
            Padding(
              padding: EdgeInsets.only(
                left: 16.kh,
                right: 16.kh,
              ),
              child: CustomButton(
                onPressed: () {
                  Get.toNamed(Routes.LOGIN);
                },
                label: "Get Started",
                color: ColorUtil.kBackground,
                labelColor: ColorUtil.kTitleTextColor,
                width: double.maxFinite,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _page(String imagePath) {
    return Column(
      children: [
        SizedBox(
          height: 420.kh,
          width: double.maxFinite,
          child: Image.asset(
            imagePath,
            fit: BoxFit.cover,
          ),
        ),
        Container(
          margin: EdgeInsets.only(
            top: 26.kh,
            left: 16.kh,
            right: 16.kh,
          ),
          child: Text(
            StringConstants.welcomeTitleText1,
            style: TextStyleUtil.textPFDinTextCompProStyleS40W500(
                color: ColorUtil.kTitleTextColor),
          ),
        ),
        Container(
          margin: EdgeInsets.only(
            top: 12.kh,
            left: 16.kh,
            right: 16.kh,
            // bottom: 12.kh,
          ),
          child: Text(
            StringConstants.welcomeSubTitleText1,
            style: TextStyleUtil.textInterStyleS16W400(
                color: ColorUtil.kSubTitleTextColor),
          ),
        )
      ],
    );
  }
}
