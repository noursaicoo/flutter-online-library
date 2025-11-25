import 'package:flutter/material.dart';
import 'package:myapp/screens/homepage.dart';
import 'package:myapp/screens/loginpage.dart';
import '../models/Authmodel.dart';
import '../services/Authservice.dart';

class SignupPage extends StatelessWidget {
  SignupPage({super.key});
  GlobalKey<FormState> _globalKey = GlobalKey();
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  TextEditingController phonecontroller = TextEditingController();
  TextEditingController namecontroller = TextEditingController();
  Authmodel? signinmodel;

  Future<void> signup({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    signinmodel = await Authservice.signupservice(
      name: name,
      email: email,
      password: password,
      phone: phone,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blue,title: Center(child: Text("Sign up")),),
      body: Center(
        child: Column(

          children: [
            Container(height: 80,),
            Form(
              key: _globalKey,
              child: Column(

                children: [
                  SizedBox(
                    width: 380,
                    height: 50,
                    child: TextField(
                      decoration: InputDecoration(label: Text("Name"),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))
                      ),

                      controller: namecontroller,
                    ),
                  ),
                  Container(height: 7,),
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
                  Container(height: 7,),

                  SizedBox(
                    width: 380,
                    height: 50,
                    child: TextField(
                      decoration: InputDecoration(label: Text("phone"),border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
                      controller: phonecontroller,
                    ),
                  ),

                ],
              ),
            ),
            Container(height: 25,),

            ElevatedButton(
              onPressed: () {
                if (_globalKey.currentState!.validate()) {
                  signup(
                    name: namecontroller.text,
                    email: emailcontroller.text,
                    password: passwordcontroller.text,
                    phone: phonecontroller.text,
                  );

                  if (signinmodel!.status == true) {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text(signinmodel!.message)));

                    Navigator.push(context, MaterialPageRoute(builder: (context) => Login(),));
                  } else {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text(signinmodel!.message)));
                  }
                }
              },
              child: Text("Sign up"),
            ),
          ],
        ),
      ),
    );
  }
}
