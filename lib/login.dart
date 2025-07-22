import 'package:flutter/material.dart';
import 'package:get/instance_manager.dart';
import 'package:get/route_manager.dart';
import 'package:projek_aas_new_mobile/controller/loginController.dart';

class Login extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    loginController controller = Get.put(loginController());

    return SafeArea(
      child: SingleChildScrollView(
      child: Container(
        width: Get.width,
        height: Get.height,
        padding: EdgeInsets.symmetric(horizontal: 20),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text('login', 
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(
              height: 20),
            Inputbox(
              isSecured: false,
              hint: 'username',
              txtController: controller.name),
            const SizedBox(
              height: 20),
            Inputbox(
              isSecured: true,
              hint: 'password', 
              txtController: controller.password),
            const SizedBox(
              height: 20),
            SizedBox(
              width: Get.width/2,
              height: 50,
              child: ElevatedButton(
                onPressed:() async{
                 print('btn pressed');
                 await controller.submit();
                },
                child: const Text('login')),
            )
            ]))),
      );
    }

}

Widget Inputbox({required String hint, required TextEditingController txtController, required bool isSecured}){
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 10),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: Colors.grey)),
    child: TextField(
      obscureText: isSecured,
      controller: txtController,
      decoration: InputDecoration(border: InputBorder.none, hintText: hint),
    ),
  );
}