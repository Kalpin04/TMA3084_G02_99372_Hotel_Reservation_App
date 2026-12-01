enum RoomType { single, double, family }

extension RoomTypeExtension on RoomType {
  String get displayName {
    switch (this) {
      case RoomType.single:
        return 'Single Room';
      case RoomType.double:
        return 'Double Room';
      case RoomType.family:
        return 'Family Room';
    }
  }

  double get price {
    switch (this) {
      case RoomType.single:
        return 120.0;
      case RoomType.double:
        return 180.0;
      case RoomType.family:
        return 250.0;
    }
  }
}
