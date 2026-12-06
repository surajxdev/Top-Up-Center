import 'package:flutter/foundation.dart';

/// Remembers which bottom-navigation tab is open: 0 Home, 1 Games, 2 Orders.
class NavigationProvider extends ChangeNotifier {
  int _index = 0;
  int get index => _index;

  void setIndex(int value) {
    if (value == _index) return;
    _index = value;
    notifyListeners();
  }
}
