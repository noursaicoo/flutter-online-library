import 'package:flutter/material.dart';
import 'package:myapp/models/Bookmodel.dart';


class Details_page extends StatelessWidget {

  Bookmodel book;
  Details_page({required this.book,super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blue,title: Center(child: Text("Book Store")),),
      body: Center(
      child: Column(children: [

        SizedBox(
            width: 200,
            height: 200,
            child: Image.network(book.imageUrl,height: 200,width: 200,errorBuilder: (context, error, stackTrace) => Icon(Icons.book),)),
        Text(book.title),
        Container(height: 7,),
        Text("Writen by ${book.author}"),
        Container(height: 7,),
        Text("\$${book.price}"),
        Container(height: 7,),
        SizedBox(
          width: 300,
            child: Text(book.description)),



      ],),
    ),
    );
  }
}
