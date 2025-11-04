import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Example1 extends StatefulWidget {
  const Example1({super.key});

  @override
  State<Example1> createState() => _Example1State();
}

class _Example1State extends State<Example1> {
  themecontroller themecontroll = Get.put(themecontroller());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Card(
          child: ListTile(
            title: Text('Theme'),
            trailing: Obx(
              () {
                return Switch(value: themecontroll.theme.value, onChanged: (value) {
                  themecontroll.changetheme(value);
                },);
              },
            ),
          ),
        ),
      ),
    );
  }
}



class themecontroller extends GetxController{
  RxBool theme = false.obs;

  changetheme(value){
    theme.value = value;
    if(value == true){
      Get.changeTheme(ThemeData.dark());
    }else{
      Get.changeTheme(ThemeData.light());
    }
  }


}