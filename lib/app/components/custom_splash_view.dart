import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mfa_fitness_app/app/services/colors.dart';
import 'package:mfa_fitness_app/app/services/responsive_size.dart';
import 'package:mfa_fitness_app/app/services/text_style_util.dart';

class CustomSplashView extends StatefulWidget {
  final Color splashColor;
  final String splashImage;
  final String splashTitle;
  final String splashSubTitle;
  final String routeName;

  const CustomSplashView({
    Key? key,
    required this.splashColor,
    required this.splashImage,
    required this.splashTitle,
    required this.splashSubTitle,
    required this.routeName,
  }) : super(key: key);

  @override
  State<CustomSplashView> createState() => _CustomSplashViewState();
}

class _CustomSplashViewState extends State<CustomSplashView> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _navigateToRoute();
  }

  _navigateToRoute() async {
    await Future.delayed(const Duration(milliseconds: 1500), () {});
    Get.offAllNamed(widget.routeName);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.splashColor,
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/images/${widget.splashImage}",
              fit: BoxFit.cover,
            ),
            28.kheightBox,
            Text(
              widget.splashTitle.toUpperCase(),
              style: TextStyleUtil.textPFDinTextCompProStyleS40W500(
                  color: ColorUtil.kWhite),
            ),
            12.kheightBox,
            Text(
              widget.splashSubTitle,
              style: TextStyleUtil.kText14_4(
                color: ColorUtil.kBrandPrimary2,
              ),
            )
          ],
        ),
      ),
    );
  }
}
