import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qpi_management/repository/timePickerRepo.dart';
import 'package:qpi_management/viewmodels/Add%20Item%20Vm/AddItemVm.dart';

class TestScreen extends StatefulWidget {
  const TestScreen({super.key});

  @override
  State<TestScreen> createState() => _TestScreenState();
}

class _TestScreenState extends State<TestScreen> {
  @override
  Widget build(BuildContext context) {
    final repo = DaterPickerRepo();
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Text('test the funtion to print in conslole'),

            SizedBox(height: 30),
            TextButton(
              onPressed: () {
                repo.selectDate(context);
              },
              child: Text('test date'),
            ),
            SizedBox(height: 30),
            TextButton(
              onPressed: () {
                context.read<AdditemVM>().getComapnyId();
              },
              child: Text('admin ID'),
            ),

            Expanded(
              child: Consumer<AdditemVM>(
                builder: (context, vm, _) {
                  return Text('this is id ${vm.adminId ?? "null"}');
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
