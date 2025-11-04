import 'package:flutter/material.dart';
import 'package:learning/Api/View_Model.dart';

class CountryView extends StatefulWidget {
  const CountryView({super.key});

  @override
  State<CountryView> createState() => _CountryViewState();
  
}

class _CountryViewState extends State<CountryView> {
  ProductApiService api = ProductApiService();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Expanded(
              child: FutureBuilder(
                future: api.GetCountrys(),
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    return ListView.builder(itemBuilder: (context, index) {
                      return ListTile(title: Text(snapshot.data[index]['title'],
                      
                      )
                          ,
                        leading: Image.network(snapshot.data[index]['thumbnail']),
                      );
                    },
                      itemCount: snapshot.data!.length,
                    );
                  } else {
                    return const Center(child: CircularProgressIndicator());
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
