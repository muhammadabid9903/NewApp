import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:newapp/components/appImages.dart';
import 'package:newapp/components/colors.dart';
import 'package:newapp/components/customtextformfield.dart';
import 'package:newapp/view/firebaseWthGetX/controllers/signup_controller.dart';
import 'package:newapp/view/firebaseWthGetX/utills/component/loading_widget.dart';
import 'package:newapp/view/firebaseWthGetX/utills/messages/snack_messge.dart';

class Signup extends StatelessWidget {
  const Signup({super.key});

  @override
  Widget build(BuildContext context) {
    SignupController signupController = Get.put(SignupController());
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 40,),
          Text('Sign Up',style: GoogleFonts.inter(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: Appcolors.Orange_base,
          ),),
          SizedBox(height: 40,),
          Textformfieldwidget(fillColor: Appcolors.Yellow_base,
              prifixicon: Icons.group, hintText: 'Enter your first name',
              hinttextcolor: Appcolors.black2, hinttextsize: 12,
          controller: signupController.firstnameController,),
          Textformfieldwidget(fillColor: Appcolors.Yellow_base,
              prifixicon: Icons.group, hintText: 'Enter your last name',
              hinttextcolor: Appcolors.black2, hinttextsize: 12,
          controller: signupController.lastnameController,),
          Textformfieldwidget(fillColor: Appcolors.Yellow_base,
              prifixicon: Icons.email, hintText: 'Enter your Email',
              hinttextcolor: Appcolors.black2, hinttextsize: 12,
          controller: signupController.emailcontroller,),
          SizedBox(height: 20,),
          Textformfieldwidget(fillColor: Appcolors.Yellow_base,
              prifixicon: Icons.lock, hintText: 'Enter your Password',
              hinttextcolor: Appcolors.black2, hinttextsize: 12,
            controller: signupController.passwordcontroller,),
          Textformfieldwidget(fillColor: Appcolors.Yellow_base,
              prifixicon: Icons.lock, hintText: 'Enter your confirm Password',
              hinttextcolor: Appcolors.black2, hinttextsize: 12,
            controller: signupController.confirmpasswordcontroller,),
 SizedBox(height: 20,),
          Obx(()=>signupController.isLoading.value?LoadingWidget():
          Container(
            height: 35,
            width: MediaQuery.of(context).size.width*0.5,
            decoration: BoxDecoration(
              color: Appcolors.Orange_base,
              borderRadius: BorderRadius.circular(25),
            ),
            child: TextButton(onPressed: ()
            async{
              await FirebaseFirestore.instance.collection('userData').add(
                  {
                    'firstname':signupController.firstnameController.text,
                    'lastname': signupController.lastnameController.text,
                    'email':signupController.emailcontroller.text,
                    'password': signupController.passwordcontroller.text,
                    'confirmpassword':signupController.confirmpasswordcontroller.text,
                  }).then((onValue){
                SnackMessge.successMessages('success', 'successfully stored userData');
              }).onError((error,handleError){
                SnackMessge.errorMessages('failed', 'failed to stored userData');
              });
                            signupController.Signup();
              },
                child: Text('Sign Up'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


