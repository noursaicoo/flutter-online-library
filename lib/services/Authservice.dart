import 'package:dio/dio.dart';

import '../models/Authmodel.dart';

class Authservice {
  static Dio dio = Dio();

  static Future<Authmodel> signupservice({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {

    try {
      final Response response = await dio.post(
        "https://librarysystemflutterteam.runasp.net/api/Registration/SignUp",
        data: {
          "name": name,
          "email": email,
          "password": password,
          "phoneNumber": phone,
        },
      );

      return Authmodel.fromjson(response.data);
    }catch(e){
      throw Exception(e);
    }

  }

  static Future<Authmodel> signinservice({
    required String email,
    required String password,
  }) async {

    try{

      final Response response = await dio.post(
        "https://librarysystemflutterteam.runasp.net/api/Registration/SignIn",
        data: {
          "email": email,
          "password": password,
        },
      );

      return Authmodel.fromjson(response.data);

    }catch(e){
      throw Exception(e);
    }


  }
}
