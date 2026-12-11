import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_support_ui_lab/main.dart';

void main() {
  test('filterTickets matches title, id and status', () {
    expect(filterTickets('checkout').length, 1);
    expect(filterTickets('SUP-102').single.title, contains('Password'));
    expect(filterTickets('resolved').length, 1);
    expect(filterTickets('').length, tickets.length);
    expect(filterTickets('zzz').isEmpty, isTrue);
  });

  testWidgets('list screen shows tickets and search filters them', (tester) async {
    await tester.pumpWidget(const SupportApp());
    expect(find.text('Support Tickets'), findsOneWidget);
    expect(find.text('Checkout payment fails on retry'), findsOneWidget);
    await tester.enterText(find.byType(SearchBar), 'invoice');
    await tester.pump();
    expect(find.text('Add invoice download button'), findsOneWidget);
    expect(find.text('Checkout payment fails on retry'), findsNothing);
  });

  testWidgets('tapping a ticket opens its detail screen', (tester) async {
    await tester.pumpWidget(const SupportApp());
    await tester.tap(find.text('Password reset email delayed'));
    await tester.pumpAndSettle();
    expect(find.text('SUP-102'), findsOneWidget);
    expect(find.textContaining('Reset emails arrive'), findsOneWidget);
    expect(find.text('Add reply'), findsOneWidget);
  });
}
