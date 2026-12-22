import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  // country picker value
  final Rx<Country> _country = Country(
    phoneCode: "1",
    countryCode: "US",
    e164Sc: 0,
    geographic: true,
    level: 1,
    name: "America",
    example: "America",
    displayName: "America",
    displayNameNoCountryCode: "US",
    e164Key: "",
  ).obs;

  Country get country => _country.value;

  set country(Country value) => _country.value = value;

  // check for phone field or email field
  final RxBool _isPhoneLogin = true.obs;
  bool get isPhoneLogin => _isPhoneLogin.value;
  set isPhoneLogin(bool value) => _isPhoneLogin.value = value;

  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  // value for phone text field
  final RxString _phoneNumber = ''.obs;
  String get phoneNumber => _phoneNumber.value;
  set phoneNumber(String value) => _phoneNumber.value = value;

  // value for email text field
  final RxString _emailAddress = ''.obs;
  String get emailAddress => _emailAddress.value;
  set emailAddress(String value) => _emailAddress.value = value;
}
