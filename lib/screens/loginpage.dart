import 'package:flutter/material.dart';
import 'package:myapp/screens/Signup_page.dart';
import 'package:myapp/screens/homepage.dart';
import '../models/Authmodel.dart';
import '../services/Authservice.dart';

class Login extends StatelessWidget {
  Login({super.key});
  GlobalKey<FormState> _globalKey = GlobalKey();
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  Authmodel? signinmodel;

  Future<void> signin({required String email, required String password}) async {
    signinmodel = await Authservice.signinservice(
      email: email,
      password: password,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blue,title: Center(child: Text("Login")),),
      body: Column(
        children: [
          SizedBox(width: 150,height: 150,child: CircleAvatar(child: Icon(Icons.account_circle),)),
          Container(height: 30,),
          Form(
            key: _globalKey,
            child: Column(
              children: [

                SizedBox(
                  width: 380,
                  height: 50,
                  child: TextFormField(
                    decoration: InputDecoration(label: Text("email"),border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
                    controller: emailcontroller,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "enter valid email";
                      }
                    },
                  ),
                ),
                Container(height: 7,),
                SizedBox(
                  width: 380,
                  height: 50,
                  child: TextField(
                    decoration: InputDecoration(label: Text("password"),border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
                    controller: passwordcontroller,
                  ),
                ),
                Container(height: 25,),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {
              if (_globalKey.currentState!.validate()) {
                signin(
                  email: emailcontroller.text,
                  password: passwordcontroller.text,
                );

                if (signinmodel!.status == true) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(signinmodel!.message)));

                  Navigator.push(context, MaterialPageRoute(builder: (context) => Homepage(),));
                } else {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(signinmodel!.message)));
                }
              }
            },
            child: Text("sign in"),
          ),
          TextButton(onPressed: (){

            Navigator.push(context, MaterialPageRoute(builder: (context) => SignupPage(),));
          },child: Text("Don't have an Acount Sign up"),)
        ],
      ),
    );
  }
}
