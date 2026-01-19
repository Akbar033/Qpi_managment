import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:flutter/material.dart';

class DropDownVm extends ChangeNotifier {
  List<Map<String, dynamic>> itemList = [];
  List<Map<String, dynamic>> updateList = [];

  String? selectedItemId;
  // first it was specification now is specificationsList
  List<String> specificationsList = [];

  /// Each spec has its own selection
  Map<int, String?> selectedSpecDropdown = {};

  /// Each spec has its own textfield
  List<TextEditingController> specControllers = [];
  // List of Controller for specification
  List<TextEditingController> infoController = [TextEditingController()];

  bool isLoading = true;

  DropDownVm() {
    fetchItems();
  }

  Future<void> fetchItems() async {
    final snapshot = await FirebaseFirestore.instance.collection('items').get();

    itemList = snapshot.docs.map((doc) {
      return {
        'id': doc.id,
        'item': doc['item'],
        'specifications': List<String>.from(doc['specifications']),
      };
    }).toList();

    isLoading = false;
    notifyListeners();
  }

  /// when item changes
  void selectItem(String? itemId) {
    selectedItemId = itemId;

    final item = itemList.firstWhere((e) => e['id'] == itemId);

    specificationsList = List<String>.from(item['specifications']);

    /// reset states
    selectedSpecDropdown.clear();
    for (var c in specControllers) {
      c.dispose();
    }
    specControllers = List.generate(
      specificationsList.length,
      (_) => TextEditingController(),
    );

    notifyListeners();
  }

  //select specification
  void selectSpec(int index, String? value) {
    selectedSpecDropdown[index] = value;
    notifyListeners();
  }

  //save data to firestore while using the button
  Future<void> saveDataToDatabase() async {
    final information = infoController
        .map((e) => e.text.trim().toString())
        .toList();

    if (selectedItemId == null) return;
    // 1. Get selected item object
    final selectedItem = itemList.firstWhere((e) => e['id'] == selectedItemId);
    final String itemName = selectedItem['item'];
    // 2. Build specification map from textfields
    final Map<String, String> specData = {};
    for (int i = 0; i < specificationsList.length; i++) {
      specData[specificationsList[i]] = specControllers[i].text;
    }
    // 3. Save to Firestore (NEW collection for user data)
    await FirebaseFirestore.instance.collection('saved_items').add({
      'item': itemName,
      'specifications': specData,
      'info': information,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  //funtion for adding more infoController
  void addMoreInfo() {
    infoController.add(TextEditingController());
    notifyListeners();
  }

  //dispose controller to release memory
  @override
  void dispose() {
    for (var c in infoController) {
      c.dispose();
    }
    super.dispose();
  }
}
