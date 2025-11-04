import 'dart:ffi';

import 'package:get/get.dart';
import 'package:flutter/material.dart';

class Imageopacity extends StatefulWidget {
  const Imageopacity({super.key});

  @override
  State<Imageopacity> createState() => _ImageopacityState();
}

class _ImageopacityState extends State<Imageopacity> {
  opacitycontroller opacitycontoll = Get.put(opacitycontroller());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Obx(() => Container(
            height: 500,
            width: 500,
            decoration: BoxDecoration(
                image: DecorationImage(image: NetworkImage('https://cdn.pixabay.com/photo/2018/08/04/11/30/draw-3583548_1280.png'),fit: BoxFit.fill,opacity: opacitycontoll.opacity.value)
            ),
          ),),
          Obx(() => Slider(value: opacitycontoll.opacity.value, onChanged: (value) {
            opacitycontoll.changeopacity(value);
          },),)
        ],
      ),
    );
  }
}


class opacitycontroller extends GetxController{
  RxDouble opacity = 0.5.obs;

  changeopacity(value){
    opacity.value = value;
  }
}