import 'package:flutter/material.dart';
import 'package:flutter_ruler_picker/flutter_ruler_picker.dart';
import 'package:get/get.dart';

class OnBoardingController extends GetxController
    with GetTickerProviderStateMixin {
  PageController pageController = PageController();

  RxInt pageCount = 0.obs;

  final TextEditingController userNameController = TextEditingController();

  // value for phone text field
  final RxString _username = ''.obs;
  String get username => _username.value;
  set username(String value) => _username.value = value;

  RxNum currentWeightValue = RxNum(40);

  late RulerPickerController _weightController;

  RulerPickerController get weightController => _weightController;

  RxNum currentHeightValue = RxNum(165);

  late RulerPickerController _heightController;

  RulerPickerController get heightController => _heightController;

  List<RulerRange> ranges = const [
    RulerRange(begin: 0, end: 10, scale: 0.1),
    RulerRange(begin: 10, end: 100, scale: 1),
    RulerRange(begin: 100, end: 1000, scale: 10),
    RulerRange(begin: 1000, end: 10000, scale: 100),
    RulerRange(begin: 10000, end: 100000, scale: 1000)
  ];

  final List<Tab> weightTabs = <Tab>[
    const Tab(
      text: "Kilograms",
    ),
    const Tab(
      text: "Pounds",
    ),
  ];

  late TabController _weightTabController;

  TabController get weightTabController => _weightTabController;

  final List<Tab> heightTabs = <Tab>[
    const Tab(
      text: "Centimeters",
    ),
    const Tab(
      text: "Foot",
    ),
  ];

  late TabController _heightTabController;

  TabController get heightTabController => _heightTabController;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    _weightController = RulerPickerController(value: currentWeightValue.value);
    _heightController = RulerPickerController(value: currentHeightValue.value);
    _weightTabController =
        TabController(vsync: this, length: weightTabs.length);
    _heightTabController =
        TabController(vsync: this, length: heightTabs.length);
  }

  @override
  void onClose() {
    // TODO: implement onClose
    _weightTabController.dispose();
    super.onClose();
  }
}
