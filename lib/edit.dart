import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Edit_page extends StatefulWidget {
  final DocumentSnapshot doc;
  Edit_page({
    required this.doc
  });
  @override
  State<Edit_page> createState() => _Edit_pageState();
}

class _Edit_pageState extends State<Edit_page> {
  @override
  TextEditingController updatename = TextEditingController();
  TextEditingController updateAge = TextEditingController();
  final db = FirebaseFirestore.instance.collection('Users');
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    updatename.text = widget.doc['Name'];
    updateAge.text = widget.doc['Age'];
  }
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 50,
              width: 300,
              child: TextFormField(
                controller: updatename,
                decoration: InputDecoration(
                    label: Text('Updatename'),
                    border: OutlineInputBorder()
                ),
              ),
            ),
            SizedBox(height: 20,),
            Container(
              height: 50,
              width: 300,
              child: TextFormField(
                controller: updateAge,
                decoration: InputDecoration(
                    label: Text('UpdateAge'),
                    border: OutlineInputBorder()
                ),
              ),
            ),
            SizedBox(height: 50,),
            ElevatedButton(onPressed: () {
              db.doc(widget.doc.id).update({
                'Name':updatename.text,
                'Age':updateAge.text
              });
              Navigator.pop(context);
            }, child: Text('Update'))
          ],
        )
      ),
    );
  }
}
