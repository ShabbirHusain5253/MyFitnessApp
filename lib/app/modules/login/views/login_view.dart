import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:mfa_fitness_app/app/components/custom_seperator.dart';
import 'package:mfa_fitness_app/app/components/custom_text_field.dart';
import 'package:mfa_fitness_app/app/routes/app_pages.dart';
import 'package:mfa_fitness_app/app/services/colors.dart';
import 'package:mfa_fitness_app/app/services/custom_button.dart';
import 'package:mfa_fitness_app/app/services/responsive_size.dart';
import 'package:mfa_fitness_app/app/services/text_style_util.dart';

import '../controllers/login_controller.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: ColorUtil.kBackground,
          foregroundColor: Colors.black,
          elevation: 0,
        ),
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                color: ColorUtil.kBackground,
                height: 140.kh,
                width: double.maxFinite,
                padding: EdgeInsets.symmetric(horizontal: 16.kw),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 60.kh,
                    ),
                    Text(
                      "GET STARTED",
                      style: TextStyleUtil.textPFDinTextCompProStyleS40W500(
                          color: ColorUtil.kTitleTextColor),
                    ),
                    Text(
                      "Enter your details",
                      style: TextStyleUtil.textInterStyleS16W400(
                          color: ColorUtil.kSubTitleTextColor),
                    ),
                  ],
                ),
              ),
              Obx(
                () => Padding(
                  padding: EdgeInsets.all(16.0.kh),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      24.kheightBox,
                      controller.isPhoneLogin
                          ? CustomTextField(
                              title: "Phone number",
                              hint: "Enter Phone number",
                              controller: controller.phoneController,
                              onChanged: (value) {
                                controller.phoneNumber = value!;
                              },
                              prefixIcon: Container(
                                padding: EdgeInsets.only(
                                    left: 8.0.kh, right: 8.kh, top: 12.kh),
                                child: InkWell(
                                  onTap: () {
                                    showCountryPicker(
                                        context: context,
                                        countryListTheme: CountryListThemeData(
                                          bottomSheetHeight: 500.kh,
                                        ),
                                        onSelect: (value) {
                                          print(
                                              "Selected Country Code :- ${value.countryCode}");
                                          controller.country = value;
                                        });
                                  },
                                  child: Text(
                                    "${controller.country.flagEmoji} +${controller.country.phoneCode}",
                                    style: TextStyleUtil.kText16_5(),
                                  ),
                                ),
                              ),
                            )
                          : CustomTextField(
                              title: "Email address",
                              hint: "Enter email",
                              controller: controller.emailController,
                              onChanged: (value) {
                                controller.emailAddress = value!;
                              },
                            ),
                      TextButton(
                        style: TextButton.styleFrom(
                          foregroundColor: ColorUtil.kcPrimaryColor,
                          padding: EdgeInsets.zero,
                          textStyle: TextStyleUtil.kText14_4(
                              color: ColorUtil.kcPrimaryColor,
                              fontWeight: FontWeight.w600),
                        ),
                        onPressed: () {
                          controller.isPhoneLogin = !controller.isPhoneLogin;
                        },
                        child: Text(
                          controller.isPhoneLogin
                              ? "Use email instead"
                              : "Use phone instead",
                        ),
                      ),
                      24.kheightBox,
                      CustomButton(
                        width: double.maxFinite,
                        label: "Continue",
                        isActive: controller.isPhoneLogin
                            ? controller.phoneNumber.length > 9
                                ? true
                                : false
                            : (controller.emailAddress.isNotEmpty &&
                                    controller.emailAddress.contains('@'))
                                ? true
                                : false,
                        labelColor: ColorUtil.kWhite,
                        onPressed: () {
                          Get.toNamed(Routes.OTP);
                        },
                      ),
                      24.kheightBox,
                      _showORSeperator(),
                      24.kheightBox,
                      CustomButton(
                        width: double.maxFinite,
                        // label: "Continue with Google",
                        color: ColorUtil.kBackground,
                        labelColor: ColorUtil.kSubTitleTextColor,
                        onPressed: () {},
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/images/google.png',
                              fit: BoxFit.cover,
                            ),
                            10.kwidthBox,
                            Text(
                              "Continue with Google",
                              style: TextStyleUtil.textInterStyleS16(
                                  color: ColorUtil.kTitleTextColor,
                                  fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                      ),
                      16.kheightBox,
                      CustomButton(
                        width: double.maxFinite,
                        // label: "Continue with Apple",
                        color: ColorUtil.kBrandNeutral5,
                        labelColor: ColorUtil.kWhite,
                        onPressed: () {},
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/images/apple.png',
                              fit: BoxFit.cover,
                            ),
                            10.kwidthBox,
                            Text(
                              "Continue with Apple",
                              style: TextStyleUtil.textInterStyleS16(
                                  color: ColorUtil.kWhite,
                                  fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ));
  }

  Widget _showORSeperator() {
    return SizedBox(
      width: double.maxFinite,
      height: 20.kh,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: 155.kw,
            child: CustomSeperator(
              color: ColorUtil.kNotActive,
            ),
          ),
          Text(
            "OR",
            style: TextStyleUtil.kText12_4(
              color: ColorUtil.kBrandNeutral4,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(
            width: 155.kw,
            child: CustomSeperator(
              color: ColorUtil.kNotActive,
            ),
          ),
        ],
      ),
    );
  }
}
