import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:learning/Homepage.dart';
import 'package:learning/signup_screen.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  @override
    final _formkey = GlobalKey<FormState>();
    TextEditingController Email = TextEditingController();
    TextEditingController Pass = TextEditingController();
    final Auth = FirebaseAuth.instance;
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _formkey,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Login',style: TextStyle(fontSize: 30),),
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
              SizedBox(height: 50,),
              ElevatedButton(onPressed: () async{
                  try{
                    await Auth.signInWithEmailAndPassword(
                        email: Email.text,
                        password: Pass.text
                    );
                    Navigator.push(context, MaterialPageRoute(builder: (context) => Homepage(),));
                  }on FirebaseAuthException catch(e){
                    print('nahi horaha bc $e');
                  }
              }, child: Text('LOGIN')),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Don't Have Account ??"),
                  TextButton(onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => SignupScreen(),));
                  }, child: Text('Sign Up')),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
