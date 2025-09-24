import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:newapp/components/colors.dart';

class Textformfieldwidget extends StatelessWidget {

  final Color fillColor;
  final IconData prifixicon;
  final IconData? suffixicon;
  final String hintText;
  final TextEditingController? controller;
  final bool obscureText;
  final Color hinttextcolor;
  final double hinttextsize;
  final FontWeight hinttextweight;
  final Color textcolor;

  const Textformfieldwidget({super.key,

    required this.fillColor,
    required this.prifixicon,
    required this.hintText,
    required this.hinttextcolor,
    required this.hinttextsize,
    this.hinttextweight=FontWeight.w600,
    this.suffixicon,
    this.obscureText=false,
    this.controller,
    this.textcolor=Colors.black,

  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: fillColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: TextFormField(
        controller: controller,

        obscureText: obscureText,
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hintText,
          prefixIcon: Icon(prifixicon,color: Colors.white,),
          suffixIcon: suffixicon !=null? Icon(suffixicon,color: Colors.white,):null,
          hintStyle: GoogleFonts.inter(
            color: hinttextcolor,
            fontSize: hinttextsize,
            fontWeight: hinttextweight

          ) ,
        ),
        style: GoogleFonts.inter(color: Colors.white),
      ),
    );
  }
}
