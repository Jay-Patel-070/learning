// import 'dart:nativewrappers/_internal/vm/lib/async_patch.dart';
import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:learning/Home_page.dart';
import 'package:learning/Homepage.dart';
import 'package:learning/Login.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  final user = FirebaseAuth.instance.currentUser;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    if(user == null){
    Timer(Duration(seconds: 10),() => Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen(),)),);
    }else{
    Timer(Duration(seconds: 10),() => Navigator.push(context, MaterialPageRoute(builder: (context) => Homepage(),)),);
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Image.network('https://99designs-blog.imgix.net/blog/wp-content/uploads/2022/06/Starbucks_Corporation_Logo_2011.svg-e1657703028844.png?auto=format&q=60&fit=max&w=930',height: 200,width: 200,),
          ),
          Align(alignment: Alignment.bottomCenter,child: CircularProgressIndicator())
        ],
      ),
    );
  }
}
