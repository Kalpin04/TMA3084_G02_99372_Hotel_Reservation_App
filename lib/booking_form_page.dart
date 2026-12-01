
import 'package:flutter/material.dart';

import 'room_list_page.dart';
import 'room_type.dart';
import 'validators.dart';

class BookingFormPage extends StatefulWidget {
  const BookingFormPage({super.key});

  @override
  State<BookingFormPage> createState() => _BookingFormPageState();
}

class _BookingFormPageState extends State<BookingFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();

  DateTime? _checkInDate;
  int _guests = 1;
  RoomType _selectedRoom = RoomType.single;
  bool _breakfast = false;
  bool _acceptedPolicy = false;
  bool _showPolicyError = false;
  bool _showDateError = false;

  static const navy = Color(0xFF17243A);
  static const gold = Color(0xFFC5A46D);

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final selectedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (selectedDate != null) {
      setState(() {
        _checkInDate = selectedDate;
        _showDateError = false;
      });
    }
  }

  void _reserveRoom() {
    final formValid = _formKey.currentState!.validate();

    setState(() {
      _showPolicyError = !_acceptedPolicy;
      _showDateError = _checkInDate == null;
    });

    if (formValid && _acceptedPolicy && _checkInDate != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => RoomListPage(
            checkInDate: _checkInDate!,
            guests: _guests,
          ),
        ),
      );
    }
  }

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: gold),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFE5E0D7)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: gold, width: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'GRAND PALACE HOTEL',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
            fontSize: 16,
          ),
        ),
        backgroundColor: navy,
        foregroundColor: Colors.white,
      ),
      body: Form(
        key: _formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [navy, Color(0xFF344968)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.hotel, color: gold, size: 38),
                  SizedBox(height: 14),
                  Text(
                    'Book a Room',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Experience comfort. Enjoy your stay.',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'GUEST INFORMATION',
              style: TextStyle(
                color: navy,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 14),

            TextFormField(
              controller: _nameController,
              decoration: _inputDecoration('Guest Name', Icons.person),
              validator: BookingValidators.validateName,
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              decoration: _inputDecoration('Phone Number', Icons.phone),
              validator: BookingValidators.validatePhone,
            ),

            const SizedBox(height: 24),

            const Text(
              'RESERVATION DETAILS',
              style: TextStyle(
                color: navy,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 14),

            Card(
              color: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: const BorderSide(color: Color(0xFFE5E0D7)),
              ),
              child: ListTile(
                leading: const Icon(Icons.calendar_month, color: gold),
                title: const Text('Check-in Date'),
                subtitle: Text(
                  _checkInDate == null
                      ? 'No date selected'
                      : '${_checkInDate!.day}/${_checkInDate!.month}/${_checkInDate!.year}',
                ),
                trailing: TextButton(
                  onPressed: _selectDate,
                  child: const Text(
                    'Select Date',
                    style: TextStyle(color: navy),
                  ),
                ),
              ),
            ),
            if (_showDateError)
              const Padding(
                padding: EdgeInsets.only(left: 12, top: 6),
                child: Text(
                  'Please select a check-in date',
                  style: TextStyle(color: Colors.red, fontSize: 12),
                ),
              ),

            const SizedBox(height: 20),

            Row(
              children: [
                const Icon(Icons.people, color: gold),
                const SizedBox(width: 10),
                const Text(
                  'Number of Guests:',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const Spacer(),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  transitionBuilder: (child, animation) {
                    return ScaleTransition(
                      scale: animation,
                      child: child,
                    );
                  },
                  child: Text(
                    '$_guests',
                    key: ValueKey(_guests),
                    style: const TextStyle(
                      color: navy,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            Slider(
              value: _guests.toDouble(),
              min: 1,
              max: 4,
              divisions: 3,
              label: '$_guests',
              activeColor: gold,
              onChanged: (value) {
                setState(() {
                  _guests = value.round();
                });
              },
            ),

            const SizedBox(height: 12),

            const Text(
              'Room Type',
              style: TextStyle(
                color: navy,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),

            RadioGroup<RoomType>(
              groupValue: _selectedRoom,
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    _selectedRoom = value;
                  });
                }
              },
              child: Column(
                children: RoomType.values.map((room) {
                  final selected = _selectedRoom == room;

                  return AnimatedContainer(
  duration: const Duration(milliseconds: 250),
  margin: const EdgeInsets.only(bottom: 8),
  decoration: BoxDecoration(
    color: selected
        ? const Color(0xFFFFF8E9)
        : Colors.white,
    borderRadius: BorderRadius.circular(14),
    border: Border.all(
      color: selected
          ? gold
          : const Color(0xFFE5E0D7),
      width: selected ? 2 : 1,
    ),
  ),
  child: Material(
    color: Colors.transparent,
    borderRadius: BorderRadius.circular(14),
    child: RadioListTile<RoomType>(
      title: Text(room.displayName),
      value: room,
      activeColor: gold,
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 12),
    ),
  ),
);
                }).toList(),
              ),
            ),

            const SizedBox(height: 8),

            Card(
              color: Colors.white,
              elevation: 0,
              child: SwitchListTile(
                title: const Text('Include Breakfast'),
                secondary: const Icon(Icons.free_breakfast, color: gold),
                value: _breakfast,
                activeThumbColor: gold,
                onChanged: (value) {
                  setState(() {
                    _breakfast = value;
                  });
                },
              ),
            ),

            const SizedBox(height: 8),

            Card(
              color: Colors.white,
              elevation: 0,
              child: CheckboxListTile(
                title: const Text('I accept the hotel policy'),
                value: _acceptedPolicy,
                activeColor: gold,
                onChanged: (value) {
                  setState(() {
                    _acceptedPolicy = value ?? false;
                    _showPolicyError = false;
                  });
                },
              ),
            ),
            if (_showPolicyError)
              const Padding(
                padding: EdgeInsets.only(left: 12, top: 6),
                child: Text(
                  'Please accept the hotel policy',
                  style: TextStyle(color: Colors.red, fontSize: 12),
                ),
              ),

            const SizedBox(height: 24),

            SizedBox(
              height: 54,
              child: ElevatedButton.icon(
                onPressed: _reserveRoom,
                icon: const Icon(Icons.hotel),
                label: const Text(
                  'Reserve Room',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: navy,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),
            const Center(
              child: Text(
                'GRAND PALACE HOTEL • YOUR COMFORT, OUR PRIORITY',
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
      ),
    );
  }
}
