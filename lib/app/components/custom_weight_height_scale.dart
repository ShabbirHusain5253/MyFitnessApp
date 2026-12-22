import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mfa_fitness_app/app/services/colors.dart';
import 'package:mfa_fitness_app/app/services/responsive_size.dart';
import 'package:mfa_fitness_app/app/services/text_style_util.dart';

///callback when scrolling changed, since you ask for int
/// i prefer double instead : 20.5 kg or 100.34 kg
typedef OnScrollChanged = void Function(double scale);

///calback when selected
typedef OnSelected = void Function(double scale);

class ScaleIndicator extends StatefulWidget {
  /// default value show in widget when first open
  final double? initialValue;

  ///what the distance for performance, min max kg so the we can pass max length to listview builder
  final int? range;
  final Color? indicatorColor;

  ///callback when scrolling changed
  final OnScrollChanged? onScrollChanged;

  ///calback when selected return double
  final OnSelected onSelected;
  final String Unit;
  const ScaleIndicator(
      {Key? key,
      this.initialValue,
      this.range,
      this.indicatorColor,
      this.onScrollChanged,
      required this.onSelected,
      required this.Unit})
      : super(key: key);

  @override
  State<ScaleIndicator> createState() => _ScaleIndicatorState();
}

class _ScaleIndicatorState extends State<ScaleIndicator> {
  // default value show in widget when first open
  late double _initialValue;

  // what the distance for performance, min max kg so the we can pass max length to listview builder
  late int _range;

  late Color _indicatorColor;

  late double _valueSelected;

  static const double _indicatorWidth = 10.0;

  @override
  void initState() {
    super.initState();
    // set your default value here
    _initialValue = 0;
    _range = 200;
    _indicatorColor = ColorUtil.kBrandNeutral4;
    _valueSelected = 0;
  }

  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollNotification>(
      onNotification: (ScrollNotification scroll) {
        double pixels = scroll.metrics.pixels;
        double result = pixels / (_indicatorWidth * 10.0);
        setState(() {
          _valueSelected = result;
          widget.onScrollChanged!(
              double.tryParse(_valueSelected.toStringAsFixed(2)) ?? 0.0);
        });
        return true;
      },
      child: SizedBox(
        width: double.infinity,
        height: 300.kh,
        child: Column(
          children: [
            60.kheightBox,
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 56.kh,
                  width: 92.kw,
                  decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.all(Radius.circular(12))),
                  child: Center(
                      child: Text(
                    "${_valueSelected.toStringAsFixed(0)}",
                    style: const TextStyle(
                        fontSize: 24.0, fontWeight: FontWeight.bold),
                  )),
                ),
                8.kwidthBox,
                Text(
                  "${widget.Unit}",
                  style: TextStyleUtil.textPFDinTextCompProStyleS40W500(
                      color: ColorUtil.kBrandNeutral4),
                )
              ],
            ),

            Expanded(
              child: ListView.builder(
                itemCount: _range,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return SizedBox(
                    width: _indicatorWidth,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Container(
                          width: 1.5,
                          height: _heightFromIndex(index),
                          decoration: BoxDecoration(
                              color: ColorUtil.kBrandNeutral4,
                              borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(5.0),
                                  topRight: Radius.circular(5.0))),
                        ),
                        const Expanded(child: SizedBox())
                      ],
                    ),
                  );
                },
              ),
            ),
            //Button for ex you wanna show it on ShowDialog or else
            // Padding(
            //   padding: const EdgeInsets.all(10.0),
            //   child: ElevatedButton(
            //       onPressed: () {
            //         widget.onSelected(
            //             double.tryParse(_valueSelected.toStringAsFixed(2)) ??
            //                 0.0);
            //       },
            //       child: const Text("Done")),
            // )
            10.kheightBox,
            SizedBox(
                width: 28.kh,
                height: 28.kh,
                child: const Image(
                    image: AssetImage("assets/images/polygon.png"))),
          ],
        ),
      ),
    );
  }

  double _heightFromIndex(int index) {
    if (index % 10 == 0) {
      return 60.0;
    } else if (index % 5 == 0) {
      return 30.0;
    }
    return 30.0;
  }
}
