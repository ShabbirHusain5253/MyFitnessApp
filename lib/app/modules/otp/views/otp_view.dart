import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:mfa_fitness_app/app/modules/login/controllers/login_controller.dart';
import 'package:mfa_fitness_app/app/routes/app_pages.dart';
import 'package:mfa_fitness_app/app/services/colors.dart';
import 'package:mfa_fitness_app/app/services/custom_button.dart';
import 'package:mfa_fitness_app/app/services/responsive_size.dart';
import 'package:mfa_fitness_app/app/services/text_style_util.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../controllers/otp_controller.dart';

class OtpView extends GetView<OtpController> {
  OtpView({Key? key}) : super(key: key);
  final LoginController loginController = Get.find<LoginController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: ColorUtil.kWhite,
        appBar: AppBar(
          backgroundColor: ColorUtil.kBackground,
          foregroundColor: Colors.black,
          elevation: 0,
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                color: ColorUtil.kBackground,
                height: 164.kh,
                width: double.maxFinite,
                padding: EdgeInsets.symmetric(horizontal: 16.kw),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 60.kh,
                    ),
                    Text(
                      "CONFIRM OTP",
                      style: TextStyleUtil.textPFDinTextCompProStyleS40W500(
                          color: ColorUtil.kTitleTextColor),
                    ),
                    Text(
                      "Please enter 6 digit OTP sent to",
                      style: TextStyleUtil.textInterStyleS16W400(
                          color: ColorUtil.kSubTitleTextColor),
                    ),
                    loginController.isPhoneLogin
                        ? Text(
                            "(+${loginController.country.phoneCode}) ${loginController.phoneNumber}",
                            style: TextStyleUtil.textInterStyleS16(
                              color: ColorUtil.kTitleTextColor,
                              fontWeight: FontWeight.w600,
                            ),
                          )
                        : Text(
                            loginController.emailAddress,
                            style: TextStyleUtil.textInterStyleS16(
                              color: ColorUtil.kTitleTextColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                  ],
                ),
              ),
              Obx(
                () => Padding(
                  padding: EdgeInsets.only(left: 16.kw, right: 16.kw),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      28.kheightBox,
                      PinCodeTextField(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        autoDisposeControllers: false,
                        appContext: context,
                        length: 6,
                        obscureText: false,
                        animationType: AnimationType.fade,
                        pinTheme: PinTheme(
                          selectedFillColor: ColorUtil.kWhite,
                          inactiveFillColor: ColorUtil.kWhite,
                          shape: PinCodeFieldShape.box,
                          borderRadius: BorderRadius.circular(8),
                          fieldHeight: 50.kh,
                          activeColor: ColorUtil.kcPrimaryColor,
                          inactiveColor: ColorUtil.kNotActive,
                          fieldWidth: 50.kw,
                          selectedColor: ColorUtil.kNotActive,
                          activeFillColor: ColorUtil.kNotActive,
                        ),
                        animationDuration: const Duration(milliseconds: 300),
                        keyboardType: TextInputType.number,
                        enableActiveFill: true,
                        controller: controller.otpController,
                        hintCharacter: '-',
                        onCompleted: (value) {
                          controller.otp.value = value;
                        },
                        onChanged: (value) {
                          print(value);
                          controller.otp.value = value;
                        },
                      ),
                      24.kheightBox,
                      CustomButton(
                        width: double.maxFinite,
                        onPressed: () {
                          Get.toNamed(Routes.ON_BOARDING);
                        },
                        label: "Continue",
                        labelColor: ColorUtil.kWhite,
                        isActive:
                            controller.otp.value.length == 6 ? true : false,
                      ),
                      24.kheightBox,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            "Didn’t receive the OTP?",
                            style: TextStyleUtil.kText14_4(
                                color: ColorUtil.kTitleTextColor,
                                fontWeight: FontWeight.w600),
                          ),
                          TextButton(
                            onPressed: () {},
                            child: Text(
                              "Resend",
                              style: TextStyleUtil.kText14_4(
                                color: ColorUtil.kcPrimaryColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ));
  }
}
