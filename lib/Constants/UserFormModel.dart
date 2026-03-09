import 'package:flutter/cupertino.dart';

class Userformmodel {
  final firestName = TextEditingController();
  final lastName = TextEditingController();
  final email = TextEditingController();
  final pass = TextEditingController();
  final role = TextEditingController();

  List<TextEditingController> get controller => [
    firestName,
    lastName,
    email,
    pass,
    role,
  ];

  void clearController() {
    for (var c in controller) {
      c.clear();
    }
  }

  void disposeController() {
    for (var c in controller) {
      c.dispose();
    }
  }
}
