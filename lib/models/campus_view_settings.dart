import 'package:flutter/foundation.dart';

class CampusViewSettings extends ChangeNotifier {
  bool _showLocations = true;

  bool get showLocations => _showLocations;
  
  void toggleLocations() {
    _showLocations = !_showLocations;
    notifyListeners();
  }
}