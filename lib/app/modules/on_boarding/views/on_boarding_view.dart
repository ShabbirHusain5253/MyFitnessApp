import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:mfa_fitness_app/app/components/custom_splash_view.dart';
import 'package:mfa_fitness_app/app/modules/on_boarding/views/user_bmi_view.dart';
import 'package:mfa_fitness_app/app/modules/on_boarding/views/user_details_view.dart';
import 'package:mfa_fitness_app/app/modules/on_boarding/views/user_dob_view.dart';
import 'package:mfa_fitness_app/app/modules/on_boarding/views/user_gender_view.dart';
import 'package:mfa_fitness_app/app/modules/on_boarding/views/user_height_measure_view.dart';
import 'package:mfa_fitness_app/app/modules/on_boarding/views/user_weight_measure_view.dart';
import 'package:mfa_fitness_app/app/routes/app_pages.dart';
import 'package:mfa_fitness_app/app/services/colors.dart';
import 'package:mfa_fitness_app/app/services/custom_button.dart';
import 'package:mfa_fitness_app/app/services/responsive_size.dart';
import 'package:mfa_fitness_app/app/services/text_style_util.dart';

import '../controllers/on_boarding_controller.dart';

class OnBoardingView extends GetView<OnBoardingController> {
  const OnBoardingView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorUtil.kWhite,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            if (controller.pageCount.value > 0) {
              controller.pageController.animateToPage(
                controller.pageCount.value = controller.pageCount.value - 1,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeIn,
              );
            } else {
              Navigator.of(context).pop();
            }
          },
        ),
        title: Text(
          'Onboarding',
          style: TextStyleUtil.kText18_6(
            color: ColorUtil.kTitleTextColor,
          ),
        ),
        centerTitle: true,
        backgroundColor: ColorUtil.kWhite,
        foregroundColor: ColorUtil.kBlack,
        elevation: 0,
      ),
      body: Obx(
        () => Column(
          children: [
            controller.pageCount.value == 5
                ? Container()
                : LinearProgressIndicator(
                    value: ((controller.pageCount.value + 1) / 5) - 0.15,
                    color: ColorUtil.kBrandSecondary4,
                    backgroundColor: ColorUtil.kBackground,
                  ),
            Expanded(
                child: PageView(
              controller: controller.pageController,
              onPageChanged: (value) {
                controller.pageCount.value = value;
              },
              children: [
                const UserDetailsView().marginOnly(left: 16.kh, right: 16.kh),
                const UserGenderView().marginOnly(left: 16.kh, right: 16.kh),
                const UserDobView().marginOnly(left: 16.kh, right: 16.kh),
                const UserWeightMeasureView(),
                const UserHeightMeasureView(),
                const UserBmiView().marginOnly(left: 16.kh, right: 16.kh),

                // UserDetailsView(Colors.green),
                // UserDetailsView(Colors.white),
              ],
            )),
          ],
        ),
      ),
      bottomNavigationBar: CustomButton(
        onPressed: () {
          if (controller.pageCount.value >= 0 &&
              controller.pageCount.value < 5) {
            controller.pageController.animateToPage(
              controller.pageCount.value = controller.pageCount.value + 1,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeIn,
            );
          } else {
            print(controller.pageCount.value.toString());
            print("Navigate to splash for home page");
            Navigator.of(context).push(MaterialPageRoute(
                builder: (_) => CustomSplashView(
                    splashColor: ColorUtil.kRedAccent4,
                    splashImage: "done_red_badge.png",
                    splashTitle: "You are all set",
                    splashSubTitle:
                        "You can later change your preferences from settings.",
                    routeName: Routes.HOME)));
          }
        },
        label: "Continue",
        color: ColorUtil.kButtonColor,
        labelColor: ColorUtil.kWhite,
        width: double.maxFinite,
      ).paddingAll(16.kh),
    );
  }
}
