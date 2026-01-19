import 'dart:developer';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qpi_management/firebase_options.dart';
import 'package:qpi_management/viewmodels/Add%20Item%20Vm/AddItemVm.dart';
import 'package:qpi_management/viewmodels/Drop_down_Vm/Drop_down_vm.dart';

import 'package:qpi_management/views/Admin%20panel/adminPanel.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    log('error occured while inilized firebase:- $e');
  }
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AdditemVM()),
        ChangeNotifierProvider(create: (_) => DropDownVm()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: AdminPanel(),
    );
  }
}
