import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:myapp/providers/bookprovider.dart';
import 'package:myapp/screens/Searchpage.dart';
import 'package:myapp/screens/loginpage.dart';
import 'package:provider/provider.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {

   return  MultiProvider(
     providers: [
       ChangeNotifierProvider(create: (context) => GetProvider(),),
       ChangeNotifierProvider(create: (context) => searchProvider(),)

     ],
     child: MaterialApp(

      title: 'Login page',
      debugShowCheckedModeBanner: false,
      home:  Login(),
      ),
   );


  }
}


