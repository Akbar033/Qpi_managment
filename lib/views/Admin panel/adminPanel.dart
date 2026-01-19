import 'package:flutter/material.dart';
import 'package:qpi_management/views/AddItem/widgets/Additem.dart';

class AdminPanel extends StatelessWidget {
  const AdminPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: Center(child: AddItemScreen())),
    );
  }
}
