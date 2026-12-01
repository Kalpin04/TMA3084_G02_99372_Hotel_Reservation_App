import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_reservation_app/booking_form_page.dart';

void main() {
  Future<void> openBookingForm(WidgetTester tester) async {
    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1;

    await tester.pumpWidget(const MaterialApp(home: BookingFormPage()));
    await tester.pumpAndSettle();
  }

  testWidgets('AC1 - Empty form displays all validation errors', (
    tester,
  ) async {
    await openBookingForm(tester);

    await tester.ensureVisible(find.text('Reserve Room'));
    await tester.tap(find.text('Reserve Room'));
    await tester.pumpAndSettle();

    expect(find.text('Please enter your name'), findsOneWidget);
    expect(find.text('Use 10 or 11 digits, numbers only'), findsOneWidget);
    expect(find.text('Please select a check-in date'), findsOneWidget);
    expect(find.text('Please accept the hotel policy'), findsOneWidget);
  });

  testWidgets('AC2 - Invalid phone number displays an error', (tester) async {
    await openBookingForm(tester);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Guest Name'),
      'Alex Tan',
    );

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Phone Number'),
      '12345',
    );

    await tester.ensureVisible(find.text('Reserve Room'));
    await tester.tap(find.text('Reserve Room'));
    await tester.pumpAndSettle();

    expect(find.text('Use 10 or 11 digits, numbers only'), findsOneWidget);
  });

  testWidgets('AC3 - Short name displays an error', (tester) async {
    await openBookingForm(tester);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Guest Name'),
      'Al',
    );

    await tester.ensureVisible(find.text('Reserve Room'));
    await tester.tap(find.text('Reserve Room'));
    await tester.pumpAndSettle();

    expect(find.text('Name must have at least 3 characters'), findsOneWidget);
  });

  testWidgets('AC4 - Valid booking opens room selection screen', (
    tester,
  ) async {
    await openBookingForm(tester);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Guest Name'),
      'Alex Tan',
    );

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Phone Number'),
      '0123456789',
    );

    await tester.ensureVisible(find.text('Select Date'));
    await tester.tap(find.text('Select Date'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('I accept the hotel policy'));
    await tester.tap(find.text('I accept the hotel policy'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Reserve Room'));
    await tester.tap(find.text('Reserve Room'));
    await tester.pumpAndSettle();

    expect(find.text('Choose Your Room'), findsOneWidget);
    expect(find.text('Single Room'), findsOneWidget);
    expect(find.text('Double Room'), findsOneWidget);
    expect(find.text('Family Room'), findsOneWidget);
  });

  testWidgets('AC5 - Correcting name removes validation error', (tester) async {
    await openBookingForm(tester);

    await tester.ensureVisible(find.text('Reserve Room'));
    await tester.tap(find.text('Reserve Room'));
    await tester.pumpAndSettle();

    expect(find.text('Please enter your name'), findsOneWidget);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Guest Name'),
      'Alex Tan',
    );
    await tester.pumpAndSettle();

    expect(find.text('Please enter your name'), findsNothing);
  });
}
