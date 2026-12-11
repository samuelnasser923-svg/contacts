import 'dart:typed_data';

/// One contact added from the bottom sheet.
class Contact {
  Contact({
    required this.name,
    required this.email,
    required this.phone,
    this.photo,
  });

  final String name;
  final String email;
  final String phone;

  /// Raw bytes of the picture picked from the gallery, if any.
  final Uint8List? photo;
}
