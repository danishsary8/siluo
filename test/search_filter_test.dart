import 'package:clothing_app/controllers/atelier_controller.dart';
import 'package:clothing_app/modules/search/atelier_search_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

void main() {
  testWidgets('price filter opens with a valid default and reset range',
      (tester) async {
    Get.testMode = true;
    Get.put(AtelierController());
    addTearDown(Get.reset);
    await tester.pumpWidget(const GetMaterialApp(home: AtelierSearchView()));
    await tester.tap(find.byIcon(CupertinoIcons.slider_horizontal_3));
    await tester.pumpAndSettle();
    final slider = tester.widget<RangeSlider>(find.byType(RangeSlider));
    expect(slider.values.start, greaterThanOrEqualTo(slider.min));
    expect(slider.values.end, lessThanOrEqualTo(slider.max));
    await tester.tap(find.text('Reset All'));
    await tester.pump();
    final reset = tester.widget<RangeSlider>(find.byType(RangeSlider));
    expect(reset.values.start, greaterThanOrEqualTo(reset.min));
    expect(reset.values.end, lessThanOrEqualTo(reset.max));
    await tester.pumpWidget(const SizedBox());
  });
}
