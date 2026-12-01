import 'package:flutter/material.dart';

import 'booking_form_page.dart';

void main() {
  runApp(const HotelReservationApp());
}

class HotelReservationApp extends StatelessWidget {
  const HotelReservationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hotel Reservation App',
      theme: ThemeData(
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFFC5A46D),
    brightness: Brightness.light,
  ),
  scaffoldBackgroundColor: const Color(0xFFF7F5F0),
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFF17243A),
    foregroundColor: Colors.white,
    centerTitle: true,
  ),
  useMaterial3: true,
),
      home: const BookingFormPage(),
    );
  }
}
