
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_reservation_app/room_list_page.dart';

void main() {
  testWidgets('Room list displays booking information and room types',
      (tester) async {
    tester.view.physicalSize = const Size(800, 1200);
    tester.view.devicePixelRatio = 1;

    await tester.pumpWidget(
      MaterialApp(
        home: RoomListPage(
          checkInDate: DateTime(2026, 12, 1),
          guests: 2,
        ),
      ),
    );

    expect(find.text('Choose Your Room'), findsOneWidget);
    expect(find.text('Check-in: 1/12/2026\nGuests: 2'), findsOneWidget);

    expect(find.text('Single Room'), findsOneWidget);
    expect(find.text('Double Room'), findsOneWidget);
    expect(find.text('Family Room'), findsOneWidget);

    expect(find.text('RM 120.00 per night'), findsOneWidget);
    expect(find.text('RM 180.00 per night'), findsOneWidget);
    expect(find.text('RM 250.00 per night'), findsOneWidget);
  });

  testWidgets('Room details expand when tapped', (tester) async {
    tester.view.physicalSize = const Size(800, 1200);
    tester.view.devicePixelRatio = 1;

    await tester.pumpWidget(
      MaterialApp(
        home: RoomListPage(
          checkInDate: DateTime(2026, 12, 1),
          guests: 2,
        ),
      ),
    );

    await tester.tap(find.text('Single Room'));
    await tester.pumpAndSettle();

    expect(find.text('Room: Single Room'), findsOneWidget);
    expect(find.text('Maximum guests: 1'), findsOneWidget);
  });
}
