import 'package:flutter/material.dart';
import 'package:myapp/models/Bookmodel.dart';
import 'package:myapp/providers/bookprovider.dart';
import 'package:myapp/screens/details_page.dart';
import 'package:myapp/services/Getservice.dart';
import 'package:provider/provider.dart';
import 'package:myapp/screens/Searchpage.dart' hide GetProvider;

import 'loginpage.dart';

//import '../models/Bookmodel.dart';

class Homepage extends StatelessWidget {

  Homepage({super.key});

   // List<Bookmodel>? bookList=[];
   //
   //
   // Future<void> getbook() async {
   //   bookList = await Getsevice.getbook();
   // }

  // List<Bookmodel> booklist=[];
  //  Future<void> gg()async{
  //
  //    booklist =await Getsevice.getbook();
  //  }


  @override
  Widget build(BuildContext context) {



    var bookprovider = Provider.of<GetProvider>(context);


    return Scaffold(appBar: AppBar(backgroundColor: Colors.blue,title: Center(child: Text("Book Store")),leading: IconButton(onPressed: (){
      Navigator.push(context, MaterialPageRoute(builder: (context) => Searchpage(),));
    }, icon: Icon(Icons.search)),),
    body:
    Consumer<GetProvider>(

      builder: (context, pro, child) {
        final bb= pro.bookList;
        if(bb==null){
           pro.getbook();
          return Center(child: CircularProgressIndicator(color: Colors.black,),);
        }else{
          return ListView.builder(

            itemCount: bb.length,
            itemBuilder: (context, index) {
              Bookmodel book = bb[index];

              return GestureDetector(
                  onDoubleTap: () {
                    Navigator.push(context, MaterialPageRoute(
                      builder: (context) => Details_page(book: book),));
                  }
                  ,
                  child: customListtile(imageUrl: book.imageUrl,
                      title: book.title,
                      price: book.price,
                      rate: book.rate));
            },
          );

        }



      }
    )
     );
  }
}

class customListtile extends StatelessWidget {

  final String imageUrl;
  final String title;
  final num price;
  final num rate;

  const customListtile({super.key, required this.imageUrl, required this.title, required this.price, required this.rate});

  @override
  Widget build(BuildContext context) {
    return ListTile(

      leading: Image.network(imageUrl,height: 80,width: 80,errorBuilder: (context, error, stackTrace) => Icon(Icons.book),),
      title: Text(title),
      subtitle: Text("\$${price}"),
      trailing: Column(children: [Icon(Icons.star),Text("${rate}")],),


    );
  }
}
