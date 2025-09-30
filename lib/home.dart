import 'package:contact_list/utils/dialog_bog.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _HomePageState();
}

class _HomePageState extends State<StatefulWidget> {


  final _nameController=TextEditingController();
  final _numberController=TextEditingController();


  List contactList = [
    ["Ali", "0303-73938383"],
    ["Ahmed", "0303-73348383"],
    ["Qasim", "0303-73938383"],
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Contacts'), backgroundColor: Colors.white),
      body:getMainListView(contactList) ,

      floatingActionButton: FloatingActionButton(
        onPressed: openDialogBox,
        backgroundColor: Color.fromRGBO(22, 26, 86, 100),
        foregroundColor: Colors.white,
        child: Icon(Icons.add),
      ),
    );
  }
  void openDialogBox(){
    showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context){
      return contactDialogBox(
        crossBtnFun: () => Navigator.of(context).pop(),
        nameController: _nameController,
        numberController: _numberController,
        saveContactBtnFun: saveContactBtnFun,
      );

    });


  }

  void saveContactBtnFun(){
    setState(() {
      contactList.add([_nameController.text,_numberController.text]);
      _nameController.clear();
      _numberController.clear();
      Navigator.of(context).pop();


    });

}


}


ListView getMainListView(List contactList) {
  return ListView.builder(
    itemBuilder: (context, index) {
      return ListTile(
        leading: CircleAvatar(
          radius: 30,
          backgroundColor: Color.fromRGBO(22, 26, 86, 50),
          backgroundImage: AssetImage('assets/pic.jpg'),
        ),
        title: Text(contactList[index][0],style: TextStyle(fontWeight: FontWeight.bold),),
        subtitle: Text(contactList[index][1]),
      );
    },
    itemCount: contactList.length,
  );
}


