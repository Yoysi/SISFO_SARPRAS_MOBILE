import 'package:flutter/cupertino.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:projek_aas_new_mobile/model/userModel.dart';
import 'package:dio/dio.dart';
import '/nav.dart';
import 'package:shared_preferences/shared_preferences.dart';


class loginController extends GetxController{

  TextEditingController name = TextEditingController();
  TextEditingController password = TextEditingController();
  String _message = "a";


  Future<void> submit() async{
    User user = 
    User(name: name.text.trim(),password: password.text.trim());  

      bool validateResult = ValidateUser(user);

     if(validateResult){
      bool serverResponse =await authenticateUser(user);
      if(serverResponse){
        await showMessage(
        context: Get.context!, title: 'Succes', 
        message: 'user login succses');
        Get.off(() => const MainNavigation());;
      }
      else{
         await showMessage(
        context: Get.context!, title: 'error',
        message: 'incorect name or password');
      }
    }else{
      await showMessage(
        context: Get.context!, title: 'error', 
        message: _message);
    }
  }

  bool ValidateUser(user){
    if (user.name == null || user.password == null) {
      _message = "Empty name or password";
      return false;
    }

    if (user.name.toString().isEmpty){
      _message = "name canot be empty";
      return false;
    }
    if (user.password.toString().trim().isEmpty){
      _message = "Password canot be empty";
      return false;
    }

    return true;
  }

  Future<bool> authenticateUser(User user) async {
  Dio dio = Dio(BaseOptions(connectTimeout: const Duration(seconds: 5)));
  String _apiUrl = "http://127.0.0.1:8000/api/user/login";

  try {
    Map<String, dynamic> requestData = {
      'name': user.name,
      'password': user.password,  
    };

    

    final response = await dio.post(_apiUrl, data: requestData);

    if (response.statusCode == 200) {
      final token = response.data['access_token'];

      // Simpan token ke shared preferences
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', token);

      print("Token saved: $token");
      return true;
    } else {
      return false;
    }
  } catch (e) {
    print("Login error: $e");
    return false;
  }
}

Future<String> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token') ?? '';
  }

  showMessage({required BuildContext context, required String title, required String message}){
    showCupertinoDialog(context: context, builder: (context){
      return CupertinoAlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          CupertinoDialogAction(child: Text('Ok'), onPressed: (){
            Get.back();
          },)
        ],
      );
    });
  }
}
