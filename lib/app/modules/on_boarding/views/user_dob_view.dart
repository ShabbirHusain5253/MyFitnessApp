import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:mfa_fitness_app/app/services/colors.dart';
import 'package:mfa_fitness_app/app/services/responsive_size.dart';
import 'package:mfa_fitness_app/app/services/text_style_util.dart';

class UserDobView extends GetView {
  const UserDobView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 40.kh,
        ),
        Text(
          "Choose Birth Date".toUpperCase(),
          style: TextStyleUtil.textPFDinTextCompProStyleS40W500(
              color: ColorUtil.kTitleTextColor),
        ),
        100.kheightBox,
        Container(
          height: 250.kh,
          width: double.maxFinite,
          child: CupertinoTheme(
            data: const CupertinoThemeData(
              textTheme: CupertinoTextThemeData(
                dateTimePickerTextStyle: TextStyle(
                  fontSize: 18,
                  letterSpacing: 2,
                ),
              ),
            ),
            child: CupertinoDatePicker(
              initialDateTime: DateTime.now(),
              mode: CupertinoDatePickerMode.date,
              dateOrder: DatePickerDateOrder.dmy,
              use24hFormat: true,
              // This shows day of week alongside day of month
              showDayOfWeek: false,
              // This is called when the user changes the date.
              onDateTimeChanged: (DateTime newDate) {
                // setState(() => date = newDate);
              },
            ),
          ),
        ),
      ],
    );
  }
}
