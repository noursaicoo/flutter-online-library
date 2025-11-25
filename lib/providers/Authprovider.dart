import 'package:flutter/cupertino.dart';
import 'package:myapp/models/Authmodel.dart';
import 'package:myapp/services/Authservice.dart';

class Authprovider extends ChangeNotifier {
  Authmodel? signinmodel;
  Authmodel? signupmodel;

  Future<void> signin({required String email, required String password}) async {
    signinmodel = await Authservice.signinservice(
      email: email,
      password: password,
    );
  }

  Future<void> signup({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    signupmodel = await Authservice.signupservice(
      name: name,
      email: email,
      password: password,
      phone: phone,
    );
  }
}
