// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:newapp/components/appimages/appImages.dart';
// import 'package:newapp/components/colors.dart';
// import 'package:newapp/components/container.dart';
// import 'package:newapp/components/customtextformfield.dart';
//
// class Signupscreen extends StatefulWidget {
//   const Signupscreen({super.key});
//
//   @override
//   State<Signupscreen> createState() => _SignupscreenState();
// }
//
// class _SignupscreenState extends State<Signupscreen> {
//   TextEditingController firstnameController=TextEditingController();
//   TextEditingController lastnameConmtroller=TextEditingController();
//   TextEditingController emailController=TextEditingController();
//   TextEditingController passwordController=TextEditingController();
//   TextEditingController confirmpasswordController=TextEditingController();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//               child: Stack(
//                 children: [
//                Positioned.fill(
//                  child:
//                  Image.asset(Appimages.Signup_background_image,fit: BoxFit.cover,),
//                ),
//                   Center(
//                     child: SingleChildScrollView(
//                       child: Column(
//                         children: [
//                           SizedBox(height: 10,),
//                           Text('WELCOME IN PLATEFORM',style: GoogleFonts.acme(
//                       fontSize: 25,
//                       fontWeight: FontWeight.w900,
//                       color: Colors.green,
//                           ),),
//                           SizedBox(height: 40,),
//
//                           Textformfieldwidget(fillColor: Appcolors.Yellow_2, prifixicon: Icons.email,
//                             hintText: 'Enter your first name', hinttextcolor: Appcolors.Orange_base,
//                             hinttextsize: 14,controller: firstnameController,),
//
//                           Textformfieldwidget(fillColor: Appcolors.Yellow_2, prifixicon: Icons.email,
//                             hintText: 'Enter your last name', hinttextcolor: Appcolors.Orange_base,
//                             hinttextsize: 14,controller: lastnameConmtroller,),
//                           Textformfieldwidget(fillColor: Appcolors.Yellow_2, prifixicon: Icons.email,
//                               hintText: 'Enter your email here', hinttextcolor: Appcolors.Orange_base,
//                               hinttextsize: 14,controller: emailController,),
//
//                           Textformfieldwidget(fillColor: Appcolors.Yellow_2, prifixicon: Icons.email,
//                             hintText: 'Enter your password ', hinttextcolor: Appcolors.Orange_base,
//                             hinttextsize: 14,controller: passwordController,),
//
//                           Textformfieldwidget(fillColor: Appcolors.Yellow_2, prifixicon: Icons.email,
//                             hintText: 'Enter your confirm password', hinttextcolor: Appcolors.Orange_base,
//                             hinttextsize: 14,controller: confirmpasswordController,),
//
//                           SizedBox(height: 10,),
//                           Custom_Button
//
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//       ),
//     );
//   }
// }
