import 'dart:js_interop';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:newapp/components/colors.dart';
import 'package:newapp/components/customtextformfield.dart';
import 'package:newapp/view/firebaseWthGetX/utills/messages/snack_messge.dart';


class Auth_Firestore extends StatefulWidget {
  const Auth_Firestore.signup_firestore({super.key});
  @override
  State<Auth_Firestore> createState() => _Auth_FirestoreState();
}
class _Auth_FirestoreState extends State<Auth_Firestore> {
  TextEditingController nameController=TextEditingController();
  TextEditingController emailController=TextEditingController();
  TextEditingController passwordController=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.cream2_color,
      body:Center(
        child: Column(
          children: [
            SizedBox(height: 50,),
            Text('Sign Up',style: GoogleFonts.leagueSpartan(
              fontSize: 25,
              fontWeight: FontWeight.w700,color: Appcolors.black2,
               ),
             ),
            SizedBox(height: 20,),
            Textformfieldwidget(fillColor: Appcolors.Orange_base,
                prifixicon: Icons.group, hintText: 'Enter your name', hinttextcolor: Appcolors.white_color,
                hinttextsize: 14,controller: nameController,),
            Textformfieldwidget(fillColor: Appcolors.Orange_base,
                prifixicon: Icons.email, hintText: 'Enter your Email', hinttextcolor: Appcolors.white_color,
                hinttextsize: 14,controller: emailController,),
            Textformfieldwidget(fillColor: Appcolors.Orange_base,
                prifixicon: Icons.lock, hintText: 'Enter your Password', hinttextcolor: Appcolors.white_color,
                hinttextsize: 14,controller: passwordController,),
            SizedBox(height: 30,),
            TextButton(
              onPressed: ()
              async{
           await FirebaseAuth.instance.createUserWithEmailAndPassword(email: emailController.text.trim(),
               password: passwordController.text.trim())
               .then((onValue)
           async{
                 String uid=await FirebaseAuth.instance.currentUser!.uid;
                 await FirebaseFirestore.instance.collection('userprofile').doc(uid)
                     .set({
                   'User name': nameController.text,
                   'Email':emailController.text,
                   'uid':uid,
                 });
                  // SnackMessge.successMessages('success', 'successfully registered');
           }).onError((error,handleError){
             error=true;
    // SnackMessge.errorMessages('failed', 'failed to regitered');
           });
              }, child: Text('SignUp',style: GoogleFonts.leagueSpartan(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Appcolors.black2,
            ),),
            ),
          ]
        ),
      ) ,
    );
  }
}
