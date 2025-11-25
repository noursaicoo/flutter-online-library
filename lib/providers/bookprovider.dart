import 'package:flutter/cupertino.dart';
import 'package:myapp/models/Bookmodel.dart';
import 'package:myapp/services/Getservice.dart';

class GetProvider extends ChangeNotifier {

   List<Bookmodel>? bookList;


  Future<void> getbook() async {
    bookList = await Getsevice.getbook();
    notifyListeners();
  }


}

