import 'package:flutter/foundation.dart';

class CampusViewSettings extends ChangeNotifier {

  // SHOW EVENT LOCATIONS PREFERENCE
  bool _showLocations = true;

  bool get showLocations => _showLocations;
  
  void toggleLocations() {
    _showLocations = !_showLocations;
    notifyListeners();
  }

  // COMPACT EVENTS VIEW PREFERENCE
  bool _compactEvents = false;

  bool get compactEvents => _compactEvents;

  void toggleCompactEvents() {
    _compactEvents = !_compactEvents;
    notifyListeners();
  }
}