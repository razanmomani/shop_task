import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shop_task/core/widgets/custom_button_widget.dart';

void main() {
  testWidgets('CustomButtonWidget renders label', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomButtonWidget(label: 'Add to Cart', onPressed: () {}),
        ),
      ),
    );
    expect(find.text('Add to Cart'), findsOneWidget);
  });
}
