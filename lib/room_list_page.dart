
import 'package:flutter/material.dart';

import 'room_type.dart';

class RoomListPage extends StatelessWidget {
  final DateTime checkInDate;
  final int guests;

  const RoomListPage({
    super.key,
    required this.checkInDate,
    required this.guests,
  });

  static const navy = Color(0xFF17243A);
  static const gold = Color(0xFFC5A46D);

  @override
  Widget build(BuildContext context) {
    final rooms = RoomType.values;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Choose Your Room',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
        backgroundColor: navy,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [navy, Color(0xFF344968)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.luggage,
                  color: gold,
                  size: 32,
                ),
                const SizedBox(height: 12),
                const Text(
                  'Your Booking Summary',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Check-in: ${checkInDate.day}/${checkInDate.month}/${checkInDate.year}\nGuests: $guests',
                  style: const TextStyle(
                    color: Colors.white,
                    height: 1.8,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          const Text(
            'Find Your Perfect Stay',
            style: TextStyle(
              color: navy,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Choose from our comfortable room options.',
            style: TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 18),

          ...rooms.map((room) {
            final maxGuests = room == RoomType.single
                ? 1
                : room == RoomType.double
                    ? 2
                    : 4;

            final roomIcon = room == RoomType.single
                ? Icons.single_bed
                : room == RoomType.double
                    ? Icons.king_bed
                    : Icons.bed;

            return Card(
              color: Colors.white,
              elevation: 1,
              margin: const EdgeInsets.only(bottom: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: const BorderSide(
                  color: Color(0xFFE5E0D7),
                ),
              ),
              clipBehavior: Clip.antiAlias,
              child: ExpansionTile(
                leading: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF8E9),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    roomIcon,
                    color: gold,
                    size: 28,
                  ),
                ),
                title: Text(
                  room.displayName,
                  style: const TextStyle(
                    color: navy,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(
                  'RM ${room.price.toStringAsFixed(2)} per night',
                  style: const TextStyle(
                    color: Colors.black54,
                  ),
                ),
                iconColor: gold,
                collapsedIconColor: navy,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    color: const Color(0xFFF7F5F0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Room: ${room.displayName}',
                          style: const TextStyle(
                            color: navy,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'ROOM DETAILS',
                          style: TextStyle(
                            color: navy,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            const Icon(
                              Icons.people_outline,
                              color: gold,
                            ),
                            const SizedBox(width: 10),
                            Text('Maximum guests: $maxGuests'),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            const Icon(
                              Icons.payments_outlined,
                              color: gold,
                            ),
                            const SizedBox(width: 10),
                            Text(
                              'Price: RM ${room.price.toStringAsFixed(2)} per night',
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),

          const SizedBox(height: 12),

          const Center(
            child: Text(
              'GRAND PALACE HOTEL • THANK YOU FOR CHOOSING US',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey,
                fontSize: 10,
                letterSpacing: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
