import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:myapp/models/Bookmodel.dart';
import 'package:provider/provider.dart';


class Searchpage extends StatelessWidget {
   Searchpage({super.key});

  GlobalKey<FormState> _globalKey = GlobalKey();
  TextEditingController namecontroller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blue,title: Center(child: Text("Search")),),
      body: Column(children: [
        
        Container(height: 30,),
        Form(
          key: _globalKey,
          child: Column(
            children: [

              SizedBox(
                width: 380,
                height: 50,
                child: TextFormField(
                  decoration: InputDecoration(label: Text("Search"),border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
                  controller: namecontroller,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "enter valid name";
                    }
                  },
                ),
              ),
              Container(height: 7,),
          ]
        ),
        
    ),
        ElevatedButton(onPressed: (){}, child: Text("Search")),
        Expanded(
          child: Consumer<searchProvider>(
              builder: (context, pro, child) {
                final bb= pro.bookList;
                if(bb==null){

                  pro.getbook(namecontroller.text);
                  return Center(child: CircularProgressIndicator(color: Colors.black,),);
                }else{
                  return ListView.builder(

                    itemCount: pro.bookList?.length,
                    itemBuilder: (context, index) {
                      dynamic book = pro.bookList?[index];

                      return  customListtile(imageUrl: book["imageUrl"],
                          title: book["title"],
                          price: book["price"],
                          rate: book["rate"]);
                    },
                  );
                }


          
              }
          ),
        )
    
        
      ],),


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

      leading: Image.network(imageUrl,height: 80,width: 80,),
      title: Text(title),
      subtitle: Text("\$${price}"),
      trailing: Column(children: [Icon(Icons.star),Text("${rate}")],),


    );
  }
}

class searchProvider extends ChangeNotifier {

  List<Bookmodel>? bookList;


  Future<void> getbook(String name) async {
    bookList = await Search_ser.getbookbyname(name);
    notifyListeners();
  }


}


class Search_ser {



  static Dio dio = Dio();

  static Future<List<Bookmodel>> getbookbyname(String name)async{

    List<Bookmodel> booklist=[];
    List<dynamic> bookmap ;

    Response response = await dio.get("https://librarysystemflutterteam.runasp.net/api/Book/GetBookByName?Bookname=$name");

    bookmap = response.data;

    for(var book in bookmap){
      booklist.add(Bookmodel.fromjson(book));
    }

    return booklist;

  }

}