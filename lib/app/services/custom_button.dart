import 'package:flutter/material.dart';
import 'package:mfa_fitness_app/app/services/colors.dart';
import 'package:mfa_fitness_app/app/services/responsive_size.dart';
import 'package:mfa_fitness_app/app/services/text_style_util.dart';

class CustomButton extends StatelessWidget {
  final bool isActive;
  final bool isBorder;
  final bool isLoading;
  final String? label;
  final double? width, fontSize, height, borderRadius, borderWidth;
  final Function()? onPressed;
  final Widget? child;
  final Color? color, borderColor, labelColor;
  final EdgeInsetsGeometry? padding;
  const CustomButton({
    super.key,
    this.label,
    this.borderRadius,
    this.fontSize,
    required this.onPressed,
    this.width,
    this.color,
    this.child,
    this.height,
    this.isActive = true,
    this.isBorder = false,
    this.borderWidth,
    this.borderColor,
    this.isLoading = false,
    this.labelColor,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: ElevatedButton(
          onPressed: isLoading || !isActive ? () {} : onPressed,
          style: ElevatedButton.styleFrom(
            minimumSize: const Size(0, 0),
            padding: padding ?? EdgeInsets.symmetric(vertical: 16.kh),
            elevation: 0,
            backgroundColor: color ??
                (isActive
                    ? ColorUtil.kcPrimaryColor
                    : ColorUtil.kcMediumGreyColor),
            shape: RoundedRectangleBorder(
                side: isBorder
                    ? BorderSide(
                        color: borderColor ?? Colors.black,
                        width: borderWidth ?? 1.kh)
                    : BorderSide.none,
                borderRadius: BorderRadius.circular(borderRadius ?? 12.kh)),
          ),
          child: isLoading
              ? isActive
                  ? SizedBox(
                      height: 20.kh,
                      width: 20.kh,
                      child:
                          const CircularProgressIndicator(color: Colors.white),
                    )
                  : SizedBox(
                      height: 20.kh,
                      width: 20.kh,
                      child:
                          const CircularProgressIndicator(color: Colors.white),
                    )
              : child ??
                  (isActive
                      ? (label ?? '').textS16W500(fontSize ?? 16.kh,
                          color: labelColor ?? Colors.white)
                      : (label ?? '').textS16W500(fontSize ?? 12.kh,
                          color: labelColor ?? Colors.black))),
    );
  }
}
