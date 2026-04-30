// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:tictactoeui/main.dart';

void main() {
  testWidgets('Tic Tac Toe basic flow', (WidgetTester tester) async {
    await tester.pumpWidget(const TicTacToeApp());

    expect(find.text('Tic Tac Toe'), findsOneWidget);
    expect(find.text('Turn of O'), findsOneWidget);

    final cells = find.byType(InkWell);
    await tester.tap(cells.at(0)); // O
    await tester.pump();
    await tester.tap(cells.at(3)); // X
    await tester.pump();
    await tester.tap(cells.at(1)); // O
    await tester.pump();
    await tester.tap(cells.at(4)); // X
    await tester.pump();
    await tester.tap(cells.at(2)); // O wins
    await tester.pump();

    expect(find.text('Player O won!'), findsOneWidget);
    expect(find.text('1'), findsOneWidget);
    expect(find.text('Next Round'), findsOneWidget);
  });
}
