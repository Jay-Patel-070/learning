import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ProductState extends StatefulWidget {
  const ProductState({super.key});

  @override
  State<ProductState> createState() => _ProductStateState();
}

class _ProductStateState extends State<ProductState> {
  final product = {
    'title': 'Nike Air Max',
    'description': 'The Nike Air Max is designed for comfort and style with breathable material and durable sole.',
    'price': 2500,
    'image': 'https://images.unsplash.com/photo-1606813908912-b4237e1ab149'
  };
  bool ontapfav = false;
  num quantity = 1;
  List myorders = [];
  @override
  Widget build(BuildContext context) {
  final price = product['price'];
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Product Details'),
      ),
      body: Column(
        children: [
          Card(
            elevation: 20,
            color: Colors.blueGrey,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                children: [
                  Padding(padding: EdgeInsetsGeometry.all(15),
                  child: Container(
                      height: 200,
                      width: double.infinity,
                      child: Image.network('https://upload.wikimedia.org/wikipedia/commons/thumb/3/38/Polished_purple_nails_with_nail_art_on.jpg/960px-Polished_purple_nails_with_nail_art_on.jpg')),
                  ),
                  SizedBox(height: 10,),
                  ListTile(
                    title: Text(product['title'].toString()),
                    subtitle: Text(product['description'].toString()),
                    trailing: IconButton(
                        onPressed: () {
                          setState(() {ontapfav = !ontapfav;});
                        },
                        icon: Icon(ontapfav == true ? Icons.favorite : Icons.favorite_border,size: 50,)),
                  ),
                  SizedBox(height: 10,),
                  ListTile(
                    title: Text('Select Quantity'),
                    subtitle: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(onPressed: () {
                          setState(() {
                            quantity++;
                          });
                        }, icon: Icon(Icons.add)),
                        Text(quantity.toString(),style: TextStyle(fontSize: 20),),
                        IconButton(onPressed: () {
                          setState(() {
                            if(quantity > 1){
                            quantity--;
                            }
                          });
                        }, icon: Icon(Icons.remove))
                      ],
                    ),
                    trailing: Text('\$${ quantity <= 1 ? (price as int) : (price as int) * quantity}',style: TextStyle(fontSize: 20),),
                  ),
                  SizedBox(height: 10,),
                  ElevatedButton(onPressed: () {
                    myorders.add({
                      'title' : product['title'].toString(),
                      'marked or not' : ontapfav,
                      'quantity' : quantity,
                      'price' : (price as int) * quantity
                    });
                    print(myorders);
                  }, child: Text('Add to cart'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
