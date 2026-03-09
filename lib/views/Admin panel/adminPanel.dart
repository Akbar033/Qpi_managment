import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qpi_management/viewmodels/Completed%20preven%20maintenance/completed_preven_vm.dart';
import 'package:qpi_management/viewmodels/Pending_Preventive/pending_preventive_vm.dart';
import 'package:qpi_management/viewmodels/inprogress%20preven%20Vm/inprogress_preven_Vm.dart';
import 'package:qpi_management/views/AddItem/widgets/Additem.dart';
import 'package:qpi_management/views/Create_info_barcode/create_info_barcode.dart';
import 'package:qpi_management/views/Edit%20Specification/Edit_Specification/EditSpecificaiton.dart';
import 'package:qpi_management/views/Fetch%20Information%20Barcode/fetch_info_barcode.dart';
import 'package:qpi_management/views/Preventive_Maintenance/Preventive_Maintenance.dart';
import 'package:qpi_management/views/Admin%20panel/widgets/admin_action_section.dart';
import 'package:qpi_management/views/Scan_Barcode/Scan_barcode.dart';
import 'package:qpi_management/views/create_user/user_signup.dart';

class AdminPanel extends StatelessWidget {
  const AdminPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 20),
              const Center(child: AddItemScreen()),
              AdminActionSection(
                pendingCount: context
                    .watch<PendingPreventiveVm>()
                    .pendingItems
                    .length,
                completedCount: context
                    .watch<CompletedPrevenVM>()
                    .completedItems
                    .length,
                inProgressPreventive: context
                    .watch<InProgressPreventiveVm>()
                    .inProgresItems
                    .length,
                onEditSpecification: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const EditSpecificationScreen(),
                    ),
                  );
                },
                onCreateUser: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CreateUser()),
                  );
                },
                onPreventiveMaintenance: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => PreventiveMaintenance()),
                  );
                },
                onAllmaintenance: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ScanBarcodeScreen(),
                    ),
                  );
                },
              ),
              SizedBox(height: 20),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => CreateInfoBarcode()),
                  );
                },
                child: Text('create infor barcode'),
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => FetchInfoBarcode()),
                  );
                },
                child: Text('Fetch for test'),
              ),
              SizedBox(height: 20),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => ScanBarcodeScreen()),
                  );
                },
                child: Text('scan barcode'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
