import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:learning/Homepage.dart';
import 'package:learning/Login.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({super.key});

  @override
    final _formkey = GlobalKey<FormState>();
    TextEditingController Email = TextEditingController();
    TextEditingController Pass = TextEditingController();
    TextEditingController Name = TextEditingController();
    TextEditingController Age = TextEditingController();
    final Auth = FirebaseAuth.instance;
    final db = FirebaseFirestore.instance.collection('Users');
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _formkey,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Signup',style: TextStyle(fontSize: 30),),
              SizedBox(height: 50,),
              Container(
                height: 50,
                width: 300,
                child: TextFormField(
                  controller: Email,
                  decoration: InputDecoration(
                    label: Text('Email'),
                    border: OutlineInputBorder()
                  ),
                ),
              ),
              SizedBox(height: 15,),
              Container(
                height: 50,
                width: 300,
                child: TextFormField(
                  controller: Pass,
                  decoration: InputDecoration(
                    label: Text('Password'),
                    border: OutlineInputBorder()
                  ),
                ),
              ),
              SizedBox(height: 15,),
              Container(
                height: 50,
                width: 300,
                child: TextFormField(
                  controller: Name,
                  decoration: InputDecoration(
                    label: Text('Name'),
                    border: OutlineInputBorder()
                  ),
                ),
              ),
              SizedBox(height: 15,),
              Container(
                height: 50,
                width: 300,
                child: TextFormField(
                  controller: Age,
                  decoration: InputDecoration(
                    label: Text('Age'),
                    border: OutlineInputBorder()
                  ),
                ),
              ),
              SizedBox(height: 50,),
              ElevatedButton(onPressed: () async{
                await Auth.createUserWithEmailAndPassword(
                    email: Email.text,
                    password: Pass.text
                );
                db.add({
                  'Email':Email.text,
                  'Password':Pass.text,
                  'Name':Name.text,
                  'Age':Age.text,
                  'Uid':FirebaseAuth.instance.currentUser!.uid,
                });
                Navigator.push(context, MaterialPageRoute(builder: (context) => Homepage(),));
              }, child: Text('SIGN UP')),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Already Have Account ??"),
                  TextButton(onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen(),));
                  }, child: Text('Login')),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
