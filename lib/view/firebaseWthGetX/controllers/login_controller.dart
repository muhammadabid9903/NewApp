import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:newapp/view/firebaseWthGetX/auth_screens/login.dart';
import 'package:newapp/view/firebaseWthGetX/utills/messages/snack_messge.dart';


class LoginController extends GetxController
{
  TextEditingController emailController=TextEditingController();
  TextEditingController passwordController=TextEditingController();
 var isLoading=false.obs;
 Login()
 async{
   await FirebaseAuth.instance.signInWithEmailAndPassword(
       email: emailController.text.trim(), password: passwordController.text.trim())
       .then((onvalue){
         isLoading.value=false;
         SnackMessge.successMessages('success', 'log in successfully');
   }).onError((error,handleError){
     SnackMessge.errorMessages('fail', 'you have entered rong password or email');
   });
 }
}
