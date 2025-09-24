import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:newapp/components/colors.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {

  String username='';
  String useremail='';
 getuserData()
 async
 {
   String userid = await FirebaseAuth.instance.currentUser!.uid;
   final userData = await FirebaseFirestore.instance.collection("userprofile")
       .doc(userid)
       .get();
   if (userData.exists) {
     username = userData.get('User name');
     useremail = userData.get('Email');
     setState(() {

     });
   }
   else {

   }
 }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 160,),
          Text('username:$username',),
          Text('useremail:$useremail',),


        ],
      ),
    );
  }
}
