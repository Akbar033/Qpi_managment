import 'dart:developer';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qpi_management/firebase_options.dart';
import 'package:qpi_management/viewmodels/Add%20Item%20Vm/AddItemVm.dart';
import 'package:qpi_management/viewmodels/Completed%20preven%20maintenance/completed_preven_vm.dart';
import 'package:qpi_management/viewmodels/CreateUser/create_userVm.dart';
import 'package:qpi_management/viewmodels/Fetch%20Info%20Barcode%20Vm/fetch_info_barcode_vm.dart';
import 'package:qpi_management/viewmodels/Fetch%20Maintenace%20by%20status/fetch_maintenaceVm.dart';
import 'package:qpi_management/viewmodels/Pending_Preventive/pending_preventive_vm.dart';
import 'package:qpi_management/viewmodels/UserSession%20Vm/user_session_vm.dart';
import 'package:qpi_management/viewmodels/correctiveVm/CorrectiveVm.dart';
import 'package:qpi_management/viewmodels/create_barcode/BarCode_infoVm.dart';
import 'package:qpi_management/viewmodels/create_admin/create_admin_vm.dart';
import 'package:qpi_management/viewmodels/Edit_Specification/Edit_Specification_Vm.dart';
import 'package:qpi_management/viewmodels/Login_Vm/Login_Vm.dart';
import 'package:qpi_management/viewmodels/Scan_barcode/scan_barcodeVm.dart';
import 'package:qpi_management/viewmodels/PreventiveVm/PreventiveVm.dart';
import 'package:qpi_management/viewmodels/inprogress%20preven%20Vm/inprogress_preven_Vm.dart';
import 'package:qpi_management/views/Admin%20panel/adminPanel.dart';
import 'package:qpi_management/views/Login_view/login_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    log('Firebase initialized successfully');
  } catch (e, stack) {
    // Stop the app, show error in debug
    log('Error initializing Firebase: $e');
    log(stack.toString());
    return; // do NOT run app if Firebase is not initialized
  }
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AdditemVM()),
        ChangeNotifierProvider(create: (_) => InfomationBarVm()),
        ChangeNotifierProvider(create: (_) => CreateAdminVm()),
        ChangeNotifierProvider(create: (_) => LoginVm()),
        ChangeNotifierProvider(create: (_) => EditSpecificaationVm()),
        ChangeNotifierProvider(create: (_) => ScanBarcodeVm()),
        ChangeNotifierProvider(create: (_) => PreventiVm()),
        ChangeNotifierProvider(create: (_) => Correctivevm()),
        ChangeNotifierProvider(create: (_) => UserSessionVm()),
        ChangeNotifierProvider(create: (_) => CreateUservm()),
        ChangeNotifierProvider(create: (_) => FetchMaintenaceVm()),
        ChangeNotifierProvider(
          create: (_) => FetchInfoBarcodeVm()..fetchInfobarcode(),
        ),
        ChangeNotifierProvider(
          create: (_) => PendingPreventiveVm()..fetchPendingItems(),
        ),
        ChangeNotifierProvider(
          create: (_) => CompletedPrevenVM()..fetchCompletedItems(),
        ),
        ChangeNotifierProvider(
          create: (_) => InProgressPreventiveVm()..fetchinProgresItems(),
        ),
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
