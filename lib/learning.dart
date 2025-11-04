import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Learning extends StatelessWidget {
  const Learning({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController Namecontroll = TextEditingController();
    TextEditingController Agecontroll = TextEditingController();
    final db = FirebaseFirestore.instance.collection('User_Data');
    return Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: () {
        showDialog(context: context, builder: (context) {
          return AlertDialog(
            title: Text('Add Names'),
            actions: [
              TextFormField(
                controller: Namecontroll,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  label: Text('Enter Name')
                ),
              ),
              SizedBox(height: 10,),
              TextFormField(
                controller: Agecontroll,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  label: Text('Enter Age')
                ),
              ),
              Row(
                children: [
                  TextButton(onPressed: () {
                    Navigator.pop(context);
                  }, child: Text('Cancel')),
                  TextButton(onPressed: () {
                    db.add({
                      'Name': Namecontroll.text,
                      'Age' : Agecontroll.text
                    });
                    Navigator.pop(context);
                  }, child: Text('Add')),
                ],
              )
            ],
          );
        },);
      },
      child: Icon(Icons.add),
      ),
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder(stream: db.snapshots(), builder: (context, snapshot) {
              if(snapshot.hasData){
                return ListView.builder(itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(snapshot.data!.docs[index]['Name']),
                    subtitle: Text(snapshot.data!.docs[index]['Age']),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(onPressed: () {
                          TextEditingController updateName = TextEditingController(text: snapshot.data!.docs[index]['Name']);
                          TextEditingController updateAge = TextEditingController(text: snapshot.data!.docs[index]['Age']);
                          showDialog(context: context, builder: (context) {
                            return AlertDialog(
                              title: Text('Update Names'),
                              actions: [
                                TextFormField(
                                  controller: updateName,
                                  decoration: InputDecoration(
                                      border: OutlineInputBorder(),
                                      label: Text('Enter Name')
                                  ),
                                ),
                                SizedBox(height: 10,),
                                TextFormField(
                                  controller: updateAge,
                                  decoration: InputDecoration(
                                      border: OutlineInputBorder(),
                                      label: Text('Enter Age')
                                  ),
                                ),
                                Row(
                                  children: [
                                    TextButton(onPressed: () {
                                      Navigator.pop(context);
                                    }, child: Text('Cancel')),
                                    TextButton(onPressed: () {
                                      db.doc(snapshot.data!.docs[index].id).update({
                                        'Name' : updateName.text,
                                        'Age' : updateAge.text
                                      });
                                      Navigator.pop(context);
                                    }, child: Text('Update')),
                                  ],
                                )
                              ],
                            );
                          },);
                        }, icon: Icon(Icons.edit,color: Colors.red,)),
                        IconButton(onPressed: () {
                          db.doc(snapshot.data!.docs[index].id).delete();
                          Navigator.pop(context);
                        }, icon: Icon(Icons.delete,color: Colors.red,)),
                      ],
                    ),
                  );
                },
                itemCount: snapshot.data!.docs.length,
                );
              }else{
                return CircularProgressIndicator();
              }
            },),
          )
        ],
      ),
    );
  }
}
