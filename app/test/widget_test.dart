// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:app/app.dart';

void main() {
  testWidgets('Home screen displays investigation content and navigates tabs', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MindCaseApp());

    expect(find.text('MIND'), findsOneWidget);
    expect(find.text('CASE'), findsOneWidget);
    expect(find.text('Featured Cases'), findsOneWidget);
    expect(find.text('Start Investigation'), findsOneWidget);

    await tester.tap(find.text('Multiplayer'));
    await tester.pumpAndSettle();
    expect(find.text('Buat ruang investigasi'), findsOneWidget);

    await tester.tap(find.text('Cases'));
    await tester.pumpAndSettle();
    expect(find.text('Daftar Kasus'), findsOneWidget);
  });
}
