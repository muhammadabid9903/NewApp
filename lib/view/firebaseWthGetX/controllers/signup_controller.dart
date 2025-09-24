import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:newapp/view/firebaseWthGetX/auth_screens/login.dart';
import 'package:newapp/view/firebaseWthGetX/auth_screens/signup.dart';
import 'package:newapp/view/firebaseWthGetX/utills/messages/snack_messge.dart';


class SignupController extends GetxController {
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  TextEditingController confirmpasswordcontroller = TextEditingController();
  TextEditingController firstnameController = TextEditingController();
  TextEditingController lastnameController = TextEditingController();

  var isLoading = false.obs;

  Signup() async {
    isLoading.value = true;

    await FirebaseAuth.instance
        .createUserWithEmailAndPassword(
      email: emailcontroller.text.trim(),
      password: passwordcontroller.text.trim(),
    )
        .then((onvalue) async {
      await FirebaseFirestore.instance
          .collection('userData')
          .doc(FirebaseAuth.instance.currentUser!.uid)
          .set({
        'firstname': firstnameController.text,
        'lastname': lastnameController.text,
        'email': emailcontroller.text,
        'password': passwordcontroller.text,
        'confirmpassword': confirmpasswordcontroller.text,
      });

      isLoading.value = false;
      SnackMessge.successMessages('Success', 'Registered successfully');
    }).onError((error, handleError) {
      isLoading.value = false;
      SnackMessge.errorMessages('Failed', 'Registration failed: $error');
    });
  }
}
