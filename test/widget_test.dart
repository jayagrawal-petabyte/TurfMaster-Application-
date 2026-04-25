import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:turf/main.dart';

void main() {
  testWidgets('App loads successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const TurfMasterApp());
    expect(find.text('TurfMaster'), findsOneWidget);
  });
}
