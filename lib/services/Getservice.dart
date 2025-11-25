import 'package:dio/dio.dart';
import 'package:myapp/models/Bookmodel.dart';

class Getsevice{

  static Dio dio = Dio();

  static Future<List<Bookmodel>> getbook()async{

    List<Bookmodel> booklist=[];
    List bookmap ;

    Response response = await dio.get("https://librarysystemflutterteam.runasp.net/api/Book/GetBooks");

    bookmap = response.data;

    for(Map<String,dynamic> book in bookmap){
      booklist.add(Bookmodel.fromjson(book));
    }

    return booklist;

  }

  // static Future<List<Map<String,dynamic>>> gettbook()async{
  //
  //
  //   List<Map<String,dynamic>> bookmap ;
  //
  //   Response response = await dio.get("https://librarysystemflutterteam.runasp.net/api/Book/GetBooks ");
  //
  //   bookmap = response.data;
  //
  //   return bookmap;
  //
  //
  //
  //
  //
  // }


}