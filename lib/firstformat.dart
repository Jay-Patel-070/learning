import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:learning/Home_page.dart';
import 'package:learning/firstmodel.dart';
import 'dart:convert';

class Firstformat extends StatefulWidget {
  const Firstformat({super.key});

  @override
  State<Firstformat> createState() => _FirstformatState();
}

class _FirstformatState extends State<Firstformat> {

  Future<ProductModel> GetProducts() async {
      final response = await http.get(Uri.parse('http://192.168.1.6:5000/api/products'));

      if (response.statusCode == 200) {
        return ProductModel.fromJson(jsonDecode(response.body));
      } else {
        return ProductModel.fromJson(jsonDecode(response.body));
      }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: FutureBuilder(future: GetProducts(), builder: (context, snapshot) {
              if(snapshot.hasData){
                return ListView.builder(itemBuilder: (context, index) {
                  return ListTile(
                    leading: Image.network(snapshot.data!.products[index].thumbnail),
                    title: Text(snapshot.data!.products[index].title),
                    trailing: Text(snapshot.data!.products[index].price.toString()),
                  );
                },
                itemCount: snapshot.data!.products.length,
                );
              }else{
                return CircularProgressIndicator();
              }
            },)
          )
        ],
      ),
    );
  }
}