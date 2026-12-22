import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mfa_fitness_app/app/services/responsive_size.dart';

class TextStyleUtil {
  static TextStyle genSans300({
    Color color = Colors.white,
    required double fontSize,
  }) {
    return TextStyle(
      fontFamily: 'General Sans',
      color: color,
      fontSize: fontSize,
      fontWeight: FontWeight.w300,
    );
  }

  static TextStyle genSans400({
    Color color = Colors.white,
    required double fontSize,
  }) {
    return TextStyle(
      fontFamily: 'General Sans',
      color: color,
      fontSize: fontSize,
      fontWeight: FontWeight.w400,
    );
  }

  static TextStyle genSans500({
    Color color = Colors.white,
    required double fontSize,
  }) {
    return TextStyle(
      fontFamily: 'General Sans',
      color: color,
      fontSize: fontSize,
      fontWeight: FontWeight.w500,
    );
  }

  static TextStyle genSans600({
    Color color = Colors.white,
    required double fontSize,
  }) {
    return TextStyle(
      fontFamily: 'General Sans',
      color: color,
      fontSize: fontSize,
      fontWeight: FontWeight.w600,
    );
  }

  static textNimbusSanLStyleS14Wregular({required Color color}) {}

  static plusJakartaSansStyleS20W700(
      {required FontWeight fontWeight, required color}) {}

  static textPFDinTextCompProStyleS40W500({required Color color}) {
    return TextStyle(
      fontFamily: 'PFDinTextCompPro',
      color: color,
      fontSize: 40.kh,
      fontWeight: FontWeight.w500,
    );
  }

  static textInterStyleS16W400({required Color color}) {
    return GoogleFonts.inter(
      fontWeight: FontWeight.w400,
      color: color,
      fontStyle: FontStyle.normal,
      fontSize: 16.kh,
      letterSpacing: 0,
    );
  }

  static textInterStyleS16(
      {required Color color, required FontWeight fontWeight}) {
    return GoogleFonts.inter(
      fontWeight: fontWeight,
      color: color,
      fontStyle: FontStyle.normal,
      fontSize: 16.kh,
      letterSpacing: 0,
    );
  }

  static kText12_4({
    Color color = Colors.black,
    FontWeight fontWeight = FontWeight.w400,
    TextDecoration textDecoration = TextDecoration.none,
  }) {
    return GoogleFonts.inter(
      fontWeight: fontWeight,
      color: color,
      fontStyle: FontStyle.normal,
      fontSize: 12.kh,
      decoration: textDecoration,
      letterSpacing: 0,
    );
  }

  static kText14_4({
    Color color = Colors.black,
    FontWeight fontWeight = FontWeight.w400,
    TextDecoration textDecoration = TextDecoration.none,
  }) {
    return GoogleFonts.inter(
      fontWeight: fontWeight,
      color: color,
      fontStyle: FontStyle.normal,
      fontSize: 14.kh,
      decoration: textDecoration,
      letterSpacing: 0,
    );
  }

  static kText16_5({
    Color color = Colors.black,
    FontWeight fontWeight = FontWeight.w500,
    TextDecoration textDecoration = TextDecoration.none,
  }) {
    return GoogleFonts.inter(
      fontWeight: fontWeight,
      color: color,
      fontStyle: FontStyle.normal,
      fontSize: 16.kh,
      decoration: textDecoration,
      letterSpacing: 0,
    );
  }

  static kText18_6({
    Color color = Colors.black,
    FontWeight fontWeight = FontWeight.w600,
    TextDecoration textDecoration = TextDecoration.none,
  }) {
    return GoogleFonts.inter(
      fontWeight: fontWeight,
      color: color,
      fontStyle: FontStyle.normal,
      fontSize: 18.kh,
      decoration: textDecoration,
      letterSpacing: 0,
    );
  }

  static kText28_6({
    Color color = Colors.black,
    FontWeight fontWeight = FontWeight.w600,
    TextDecoration textDecoration = TextDecoration.none,
  }) {
    return GoogleFonts.inter(
      fontWeight: fontWeight,
      color: color,
      fontStyle: FontStyle.normal,
      fontSize: 28.kh,
      decoration: textDecoration,
      letterSpacing: 0,
    );
  }

  static kText32_6({
    Color color = Colors.black,
    FontWeight fontWeight = FontWeight.w600,
    TextDecoration textDecoration = TextDecoration.none,
  }) {
    return GoogleFonts.inter(
      fontWeight: fontWeight,
      color: color,
      fontStyle: FontStyle.normal,
      fontSize: 32.kh,
      decoration: textDecoration,
      letterSpacing: 0,
    );
  }

  static kText40_6({
    Color color = Colors.black,
    FontWeight fontWeight = FontWeight.w600,
    TextDecoration textDecoration = TextDecoration.none,
  }) {
    return GoogleFonts.inter(
      fontWeight: fontWeight,
      color: color,
      fontStyle: FontStyle.normal,
      fontSize: 40.kh,
      decoration: textDecoration,
      letterSpacing: 0,
    );
  }

  static kText48_6({
    Color color = Colors.black,
    FontWeight fontWeight = FontWeight.w600,
    TextDecoration textDecoration = TextDecoration.none,
  }) {
    return GoogleFonts.inter(
      fontWeight: fontWeight,
      color: color,
      fontStyle: FontStyle.normal,
      fontSize: 48.kh,
      decoration: textDecoration,
      letterSpacing: 0,
    );
  }

  static kText50_6({
    Color color = Colors.black,
    FontWeight fontWeight = FontWeight.w600,
    TextDecoration textDecoration = TextDecoration.none,
  }) {
    return GoogleFonts.inter(
      fontWeight: fontWeight,
      color: color,
      fontStyle: FontStyle.normal,
      fontSize: 50.kh,
      decoration: textDecoration,
      letterSpacing: 0,
    );
  }
}

extension AppText on String {
  String get string => this;

  Widget textS16W500(double fontSize,
          {Color color = Colors.black, TextAlign? textAlign}) =>
      Text(
        string,
        textAlign: textAlign,
        style: GoogleFonts.inter(
          fontWeight: FontWeight.w500,
          color: color,
          fontStyle: FontStyle.normal,
          fontSize: 16.kh,
          letterSpacing: 0,
        ),
      );

  Widget text300(double fontSize,
          {Color color = Colors.black, TextAlign? textAlign}) =>
      Text(
        string,
        textAlign: textAlign,
        style: TextStyle(
          fontFamily: 'General Sans',
          color: color,
          fontSize: fontSize,
          fontWeight: FontWeight.w300,
        ),
      );

  Widget text400(double fontSize,
          {Color color = Colors.black, TextAlign? textAlign}) =>
      Text(
        string,
        textAlign: textAlign,
        style: TextStyle(
          fontFamily: 'General Sans',
          color: color,
          fontSize: fontSize,
          fontWeight: FontWeight.w400,
        ),
      );

  Widget text500(double fontSize,
          {Color color = Colors.black, TextAlign? textAlign}) =>
      Text(
        string,
        textAlign: textAlign,
        style: TextStyle(
          fontFamily: 'General Sans',
          color: color,
          fontSize: fontSize,
          fontWeight: FontWeight.w500,
        ),
      );

  Widget text600(double fontSize,
          {Color color = Colors.black,
          TextAlign? textAlign,
          TextStyle? style}) =>
      Text(
        string,
        textAlign: textAlign,
        style: style ??
            TextStyle(
              fontFamily: 'General Sans',
              color: color,
              fontSize: fontSize,
              fontWeight: FontWeight.w600,
            ),
      );
}
