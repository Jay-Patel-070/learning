import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:learning/Login.dart';
import 'package:learning/edit.dart';

class Homepage extends StatelessWidget {
  Homepage({super.key});
  final db = FirebaseFirestore.instance.collection('Users');
  final dbcrud = FirebaseFirestore.instance.collection('Crud');
  final currentuser = FirebaseAuth.instance.currentUser!.uid;
  @override
  Widget build(BuildContext context) {
    TextEditingController addname = TextEditingController();
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: StreamBuilder(
            stream: db.where('Uid',isEqualTo: currentuser).snapshots(),
            builder: (context, snapshot) {
              if(snapshot.hasData){
                return Text(snapshot.data!.docs.first['Email']);
              }else{
                return CircularProgressIndicator();
              }
            },
        ),
        actions: [
          IconButton(onPressed: () async{
            await FirebaseAuth.instance.signOut();
            Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen(),));
          }, icon: Icon(Icons.logout))
        ],
      ),
      body: Column(
        children: [
          Container(
            height: 100,
            child: StreamBuilder(
                stream: db.where('Uid',isEqualTo: currentuser).snapshots(),
                builder: (context, snapshot) {
                  if(snapshot.hasData){
                    return ListView.builder(itemBuilder: (context, index) {
                      return ListTile(
                        title: Text(snapshot.data!.docs[index]['Name'],style: TextStyle(fontSize: 30),),
                        subtitle: Text(snapshot.data!.docs[index]['Age'],style: TextStyle(fontSize: 30),),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(onPressed: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => Edit_page(doc: snapshot.data!.docs[index]),));
                            }, icon: Icon(Icons.edit,size: 30,)),
                            IconButton(onPressed: () {
                              db.doc(snapshot.data!.docs[index].id).delete();
                            }, icon: Icon(Icons.delete,size: 30,))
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
          ),
          Text('Curd operations',style: TextStyle(fontSize: 50),),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 50,
                width: 300,
                child: TextFormField(
                  controller: addname,
                  decoration: InputDecoration(
                      label: Text('addname'),
                      border: OutlineInputBorder()
                  ),
                ),
              ),
              IconButton(onPressed: () {
                dbcrud.add({
                  'Name':addname.text,
                  'Uid':currentuser
                });
                addname.clear();
              }, icon: CircleAvatar(child: Icon(Icons.arrow_upward))),
            ],
          ),
          SizedBox(height: 15,),
          Expanded(child: StreamBuilder(
            stream: dbcrud.where('Uid',isEqualTo: currentuser).snapshots(),
            builder: (context, snapshot) {
              if(snapshot.hasData){
                return GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,crossAxisSpacing: 4,mainAxisSpacing: 6, mainAxisExtent: MediaQuery.of(context).size.height * 0.08, ),
                  itemBuilder: (context, index) {
                  return Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        width: 5,
                        color: Colors.purple
                      ),
                      color:Colors.purpleAccent,
                      borderRadius: BorderRadius.circular(30)
                    ),
                    child: ListTile(
                      title: Text(snapshot.data!.docs[index]['Name'],style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        overflow: TextOverflow.ellipsis
                      ),),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(onPressed: () {
                            TextEditingController updatename = TextEditingController(text: snapshot.data!.docs[index]['Name']);
                            showDialog(context: context, builder: (context) {
                              return AlertDialog(
                                title: Text('Update'),
                                content: TextFormField(
                                  controller: updatename,
                                  decoration: InputDecoration(
                                      label: Text('updatename'),
                                      border: OutlineInputBorder()
                                  ),
                                ),
                                actions: [
                                  TextButton(onPressed: () {
                                    Navigator.pop(context);
                                  }, child: Text('cancel')),
                                  TextButton(onPressed: () {
                                    dbcrud.doc(snapshot.data!.docs[index].id).update({
                                      'Name':updatename.text
                                    });
                                    Navigator.pop(context);
                                  }, child: Text('Update'))
                                ],
                              );
                            },);
                          }, icon: Icon(Icons.edit,color: Colors.white,)),
                          IconButton(onPressed: () {
                            dbcrud.doc(snapshot.data!.docs[index].id).delete();
                          }, icon: Icon(Icons.delete,color: Colors.white,))
                        ],
                      ),
                    ),
                  );
                },
                  itemCount: snapshot.data!.docs.length,
                );
              }else{
                return CircularProgressIndicator();
              }
            },),)
        ],
      ),
    );
  }
}
