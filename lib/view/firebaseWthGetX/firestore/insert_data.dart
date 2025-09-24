import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:newapp/components/customtextformfield.dart';

class InsertData extends StatefulWidget {
  const InsertData({super.key});

  @override
  State<InsertData> createState() => _InsertDataState();
}

class _InsertDataState extends State<InsertData> {

  TextEditingController nameController=TextEditingController();
  TextEditingController fnameController=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Textformfieldwidget(fillColor: fillColor, prifixicon: prifixicon, hintText: hintText, hinttextcolor: hinttextcolor, hinttextsize: hinttextsize)
          // TextButton(onPressed: ()
          // async{
          //   await FirebaseFirestore.instance.collection('userprofile').add({
          //     'name':nameController.text,
          //     'fname':fnameController.text,
          //   });
          //
          // }, child: Text('Insert')),
        ],
      ),
    );
  }
}
