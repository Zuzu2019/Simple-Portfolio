import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final goRouterNotifierProvider = ChangeNotifierProvider<GoRouterNotifier>((ref) {
  return GoRouterNotifier();
});

class GoRouterNotifier extends ChangeNotifier {
  String _authStatus = 'unknown'; // puede ser un enum o bool

  String get authStatus => _authStatus;

  set authStatus(String value) {
    if (value != _authStatus) {
      _authStatus = value;
      notifyListeners();
    }
  }
}
