import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class contactDialogBox extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController numberController;
  VoidCallback saveContactBtnFun;
  VoidCallback crossBtnFun;

  contactDialogBox({super.key,
    required this.nameController,
    required this.numberController,
    required this.saveContactBtnFun,
    required this.crossBtnFun,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('Add New Contact'),
          InkWell(onTap: crossBtnFun, child: Icon(Icons.close)),
        ],
      ),
      content: SizedBox(
        height: 150,
        child: Column(
          spacing: 16,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            getTextField("Contact Name", nameController),
            getTextField("Contact Number", numberController, true),
          ],
        ),
      ),
      actions: [
        SizedBox(
          width: 120,
          child: ElevatedButton(onPressed: saveContactBtnFun, child: Text("Save")),
        ),
      ],
    );
  }
}

TextField getTextField(
  String title,
  TextEditingController? controllerName, [
  bool numKeyboard = false,
]) {
  return TextField(
    controller: controllerName,
    keyboardType: numKeyboard ? TextInputType.phone : TextInputType.text,
    decoration: InputDecoration(
      hintText: title,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(21),
          bottomLeft: Radius.circular(21),
        ),
      ),
    ),
  );
}
