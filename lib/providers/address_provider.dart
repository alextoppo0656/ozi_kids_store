import 'package:flutter/foundation.dart';

class AddressProvider extends ChangeNotifier {
  String _selectedAddress = 'Home - Flat 2, Road 2, 7, Sector 11...';

  final List<String> _addresses = [
    'Home - Flat 2, Road 2, 7, Sector 11...',
    'Work - Office Tower, Block A, Floor 5...',
    'Mom\'s Place - Villa 12, Green Park...',
  ];

  String get selectedAddress => _selectedAddress;
  List<String> get addresses => _addresses;

  void setAddress(String address) {
    _selectedAddress = address;
    notifyListeners();
  }
}