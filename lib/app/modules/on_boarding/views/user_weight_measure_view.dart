import 'package:flutter/material.dart';
import 'package:flutter_ruler_picker/flutter_ruler_picker.dart';

import 'package:get/get.dart';
import 'package:mfa_fitness_app/app/modules/on_boarding/controllers/on_boarding_controller.dart';
import 'package:mfa_fitness_app/app/services/colors.dart';
import 'package:mfa_fitness_app/app/services/responsive_size.dart';
import 'package:mfa_fitness_app/app/services/text_style_util.dart';

class UserWeightMeasureView extends GetView<OnBoardingController> {
  const UserWeightMeasureView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 40.kh,
          ),
          Text(
            "What is your current weight?".toUpperCase(),
            style: TextStyleUtil.textPFDinTextCompProStyleS40W500(
                color: ColorUtil.kTitleTextColor),
          ).marginOnly(left: 16.kh, right: 16.kh),
          100.kheightBox,
          Center(
            child: Container(
              height: 36.kh,
              width: 240.kw,
              decoration: BoxDecoration(
                color: ColorUtil.kBackground,
                borderRadius: BorderRadius.circular(20.kh),
              ),
              child: TabBar(
                controller: controller.weightTabController,
                indicator: BoxDecoration(
                  color: ColorUtil.kWhite,
                  borderRadius: BorderRadius.circular(20.kh),
                  border: Border.all(
                    width: 2.kw,
                    color: ColorUtil.kBackground,
                  ),
                ),
                labelColor: ColorUtil.kBlack,
                unselectedLabelColor: ColorUtil.kSubTitleTextColor,
                tabs: controller.weightTabs,
              ),
            ),
          ),
          40.kheightBox,
          Expanded(
            child: TabBarView(
              controller: controller.weightTabController,
              children: [
                Column(
                  children: [
                    Center(
                        child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          controller.currentWeightValue.toString(),
                          style: TextStyleUtil.kText48_6(
                            color: ColorUtil.kBlack,
                            fontWeight: FontWeight.w400,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        5.kwidthBox,
                        Text(
                          "Kg",
                          style: TextStyleUtil.kText14_4(
                              color: ColorUtil.kSubTitleTextColor),
                        ),
                      ],
                    )),
                    23.kheightBox,
                    RulerPicker(
                      controller: controller.weightController,
                      onBuildRulerScaleText: (index, value) {
                        return value.toInt().toString();
                      },
                      ranges: controller.ranges,
                      scaleLineStyleList: [
                        ScaleLineStyle(
                            color: Colors.grey,
                            width: 2,
                            height: 80.kh,
                            scale: 0),
                        ScaleLineStyle(
                            color: Colors.grey,
                            width: 2,
                            height: 40.kh,
                            scale: -1)
                      ],
                      onValueChanged: (value) {
                        controller.currentWeightValue.value = value.toInt();
                      },
                      width: MediaQuery.of(context).size.width,
                      height: 110.kh,
                      rulerMarginTop: 20.kh,
                      rulerBackgroundColor: ColorUtil.kBackground,
                      rulerScaleTextStyle: TextStyleUtil.kText18_6(
                          color: ColorUtil.kSubTitleTextColor,
                          fontWeight: FontWeight.w400),
                      marker: SizedBox(
                        height: 145.kh,
                        width: 25.kh,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Image.asset(
                              "assets/images/polygon_1.png",
                              fit: BoxFit.cover,
                            ),
                            Expanded(
                              child: Container(
                                width: 2.kw,
                                color: ColorUtil.kBrandSecondary4,
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                        child: Container(
                      color: ColorUtil.kBackground,
                    )),
                  ],
                ),
                Column(
                  children: [
                    Center(
                        child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          controller.currentWeightValue.toString(),
                          style: TextStyleUtil.kText48_6(
                            color: ColorUtil.kBlack,
                            fontWeight: FontWeight.w400,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        5.kwidthBox,
                        Text(
                          "lb",
                          style: TextStyleUtil.kText14_4(
                              color: ColorUtil.kSubTitleTextColor),
                        ),
                      ],
                    )),
                    23.kheightBox,
                    RulerPicker(
                      controller: controller.weightController,
                      onBuildRulerScaleText: (index, value) {
                        return value.toInt().toString();
                      },
                      ranges: controller.ranges,
                      scaleLineStyleList: [
                        ScaleLineStyle(
                            color: Colors.grey,
                            width: 2,
                            height: 80.kh,
                            scale: 0),
                        ScaleLineStyle(
                            color: Colors.grey,
                            width: 2,
                            height: 40.kh,
                            scale: -1)
                      ],
                      onValueChanged: (value) {
                        controller.currentWeightValue.value = value.toInt();
                      },
                      width: MediaQuery.of(context).size.width,
                      height: 110.kh,
                      rulerMarginTop: 20.kh,
                      rulerBackgroundColor: ColorUtil.kBackground,
                      rulerScaleTextStyle: TextStyleUtil.kText18_6(
                          color: ColorUtil.kSubTitleTextColor,
                          fontWeight: FontWeight.w400),
                      marker: SizedBox(
                        height: 145.kh,
                        width: 25.kh,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Image.asset(
                              "assets/images/polygon_1.png",
                              fit: BoxFit.cover,
                            ),
                            Expanded(
                              child: Container(
                                width: 2.kw,
                                color: ColorUtil.kBrandSecondary4,
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                        child: Container(
                      color: ColorUtil.kBackground,
                    )),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
