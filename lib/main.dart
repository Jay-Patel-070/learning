import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:learning/Api/view.dart';
import 'package:learning/Home_page.dart';
import 'package:learning/Homepage.dart';
import 'package:learning/barcodepracticle/BarcodeScanScreen.dart';
import 'package:learning/counter_app.dart';
import 'package:learning/edit.dart';
import 'package:learning/firstformat.dart';
import 'package:learning/getxstate/example1.dart';
import 'package:learning/getxstate/imageopacity.dart';
import 'package:learning/learning.dart';
import 'package:learning/practicetask/product_state.dart';
import 'package:learning/signup_screen.dart';
import 'package:learning/Login.dart';
import 'package:learning/splash_screen.dart';
import 'package:learning/Cirlce.dart';


void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      home: CountryView(),
    );
  }
}

