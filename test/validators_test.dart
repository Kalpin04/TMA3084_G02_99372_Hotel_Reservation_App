import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_reservation_app/validators.dart';

void main() {
  group('Name Validation Tests', () {
    test('Valid name is accepted', () {
      expect(BookingValidators.validateName('Alex Tan'), null);
    });

    test('Empty name is rejected', () {
      expect(BookingValidators.validateName(''), 'Please enter your name');
    });

    test('Null name is rejected', () {
      expect(BookingValidators.validateName(null), 'Please enter your name');
    });

    test('Name with one character is rejected', () {
      expect(
        BookingValidators.validateName('A'),
        'Name must have at least 3 characters',
      );
    });

    test('Name with two characters is rejected', () {
      expect(
        BookingValidators.validateName('Al'),
        'Name must have at least 3 characters',
      );
    });

    test('Name with three characters is accepted', () {
      expect(BookingValidators.validateName('Alex'), null);
    });

    test('Name with spaces only is rejected', () {
      expect(BookingValidators.validateName('   '), 'Please enter your name');
    });
  });

  group('Phone Validation Tests', () {
    test('Valid 10-digit phone number is accepted', () {
      expect(BookingValidators.validatePhone('0123456789'), null);
    });

    test('Valid 11-digit phone number is accepted', () {
      expect(BookingValidators.validatePhone('01234567890'), null);
    });

    test('Empty phone number is rejected', () {
      expect(
        BookingValidators.validatePhone(''),
        'Use 10 or 11 digits, numbers only',
      );
    });

    test('Phone number with 5 digits is rejected', () {
      expect(
        BookingValidators.validatePhone('12345'),
        'Use 10 or 11 digits, numbers only',
      );
    });

    test('Phone number with 9 digits is rejected', () {
      expect(
        BookingValidators.validatePhone('012345678'),
        'Use 10 or 11 digits, numbers only',
      );
    });

    test('Phone number with 12 digits is rejected', () {
      expect(
        BookingValidators.validatePhone('012345678901'),
        'Use 10 or 11 digits, numbers only',
      );
    });

    test('Phone number containing letters is rejected', () {
      expect(
        BookingValidators.validatePhone('01234ABCDE'),
        'Use 10 or 11 digits, numbers only',
      );
    });

    test('Phone number containing spaces is rejected', () {
      expect(
        BookingValidators.validatePhone('01234 56789'),
        'Use 10 or 11 digits, numbers only',
      );
    });
  });
}
