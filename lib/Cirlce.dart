import 'package:flutter/material.dart';

class Cirlceee extends StatefulWidget {
  const Cirlceee({super.key});

  @override
  State<Cirlceee> createState() => _CirlceeeState();
}

class _CirlceeeState extends State<Cirlceee> {
  bool show = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(onPressed: () {

            }, child: Text('Go Next'))
          ],
        ),
      ),
    );
  }
}
