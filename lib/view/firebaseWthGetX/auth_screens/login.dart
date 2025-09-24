import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:newapp/components/colors.dart';
import 'package:newapp/components/customtextformfield.dart';
import 'package:newapp/view/firebaseWthGetX/controllers/login_controller.dart';
import 'package:newapp/view/firebaseWthGetX/utills/component/loading_widget.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    LoginController logInController=Get.put(LoginController());
    return Scaffold(
      body: Center(
        child: Column(
          children: [
             SizedBox(height: 100,),
            Text('Log In',style: GoogleFonts.leagueSpartan(fontSize: 22,fontWeight: FontWeight.w700,
                color: Appcolors.Orange_base),),
            SizedBox(height: 30,),
            Textformfieldwidget(fillColor: Appcolors.Yellow_base,
              prifixicon: Icons.email, hintText: 'Enter your Email',
              hinttextcolor: Appcolors.black2, hinttextsize: 12,
              controller: logInController.emailController,),
            SizedBox(height: 20,),
            Textformfieldwidget(fillColor: Appcolors.Yellow_base,
              prifixicon: Icons.lock, hintText: 'Enter your Password',
              hinttextcolor: Appcolors.black2, hinttextsize: 12,
              controller: logInController.passwordController,),
            SizedBox(height: 20,),
            Obx(()=>logInController.isLoading.value?LoadingWidget():
                TextButton(onPressed: (){
                  logInController.Login();
                }, child: Text('Log In',style: GoogleFonts.leagueSpartan(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Appcolors.black2,
                ),))
            ),
          ],
        ),
      ),
    );
  }
}
