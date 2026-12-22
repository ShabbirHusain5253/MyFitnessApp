import 'package:flutter/material.dart';
import 'responsive_size.dart';
import 'colors.dart';
import 'text_style_util.dart';

class CustomButtonOld extends StatelessWidget {
  final String title;
  final bool disabled;
  final bool isloading;
  final VoidCallback? onTap;
  final bool outline;
  final Widget? leading;
  final Widget? trailing;
  final LinearGradient? linearGradient;
  final Color? color;
  final Color? textColor;
  final double? borderRadius;

  const CustomButtonOld({
    Key? key,
    required this.title,
    this.disabled = false,
    this.isloading = false,
    this.onTap,
    this.leading,
    this.trailing,
    this.linearGradient,
    this.color,
    this.textColor,
    this.borderRadius,
  })  : outline = false,
        super(key: key);

  const CustomButtonOld.outline({
    required this.title,
    this.onTap,
    this.leading,
    this.trailing,
    this.linearGradient,
    this.color,
    this.borderRadius,
    this.textColor,
  })  : disabled = false,
        isloading = false,
        outline = true;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        GestureDetector(
          onTap: onTap,
          child: AbsorbPointer(
            child: Container(
              width: double.infinity,
              height: 48.kh,
              alignment: Alignment.center,
              decoration: !outline
                  ? BoxDecoration(
                      color: !disabled
                          ? color ?? ColorUtil.kcPrimaryColor
                          : color ?? ColorUtil.kcMediumGreyColor,
                      borderRadius:
                          BorderRadius.circular(borderRadius ?? 12.kh),
                      gradient: linearGradient ??
                          LinearGradient(
                              begin: const Alignment(0, 0),
                              end: const Alignment(0, 0),
                              colors: [
                                !disabled
                                    ? color ?? ColorUtil.kcPrimaryColor
                                    : color ?? ColorUtil.kcMediumGreyColor,
                                !disabled
                                    ? color ?? ColorUtil.kcPrimaryColor
                                    : color ?? ColorUtil.kcMediumGreyColor
                              ]),
                    )
                  : BoxDecoration(
                      color: Colors.transparent,
                      borderRadius:
                          BorderRadius.circular(borderRadius ?? 12.kh),
                      border: Border.all(
                        color: color ?? ColorUtil.kcPrimaryColor,
                        width: 1,
                      )),
              child: !isloading
                  ? Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (leading != null) leading!,
                        if (leading != null) SizedBox(width: 5.kw),
                        Text(
                          title,
                          style: TextStyleUtil.textInterStyleS16(
                            fontWeight: FontWeight.w500,
                            color: textColor ?? ColorUtil.kTitleTextColor,
                          ),
                        ),
                        if (trailing != null) SizedBox(width: 5.kw),
                        if (trailing != null) trailing!,
                      ],
                    )
                  : CircularProgressIndicator(
                      strokeWidth: 8,
                      valueColor: AlwaysStoppedAnimation(Colors.white),
                    ),
            ),
          ),
        ),
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {},
            child: Ink(
              width: double.infinity,
              height: 48.kh,
            ),
          ),
        ),
      ],
    );
  }
}
