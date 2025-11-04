import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ProductApiService{
  Future GetCountrys() async {
    final response = await http.get(
        Uri.parse('https://dummyjson.com/products'));
    final data = jsonDecode(response.body.toString());
    if (response.statusCode == 200) {
      return data['products'];
    }
    else {
      return CircularProgressIndicator();
    }
  }
}