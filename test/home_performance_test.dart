import 'package:clothing_app/controllers/atelier_controller.dart';
import 'package:clothing_app/controllers/account_controller.dart';
import 'package:clothing_app/modules/home/atelier_home_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

void main() {
  testWidgets('countdown updates without rebuilding the home scroll view',
      (tester) async {
    Get.testMode = true;
    Get.put(AtelierController());
    Get.put(AccountController());
    addTearDown(Get.reset);
    final previous = FlutterError.onError;
    FlutterError.onError = (details) {
      if (details.exception is! NetworkImageLoadException) {
        previous?.call(details);
      }
    };
    addTearDown(() => FlutterError.onError = previous);
    await tester.pumpWidget(const GetMaterialApp(home: AtelierHomeView()));
    await tester.pump(const Duration(milliseconds: 500));
    final before =
        tester.widget<CustomScrollView>(find.byType(CustomScrollView).first);
    await tester.pump(const Duration(seconds: 1));
    final after =
        tester.widget<CustomScrollView>(find.byType(CustomScrollView).first);
    expect(identical(before, after), isTrue);
    await tester.pumpWidget(const SizedBox());
  });
}
