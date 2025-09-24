import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Custom_Button extends StatelessWidget {
  final String text;
  final Color? color;
  final double height;
  final double width;
  final double borderRadius;
  final TextStyle textStyle;
  final Color textcolor;
  final VoidCallback onPressed;
  const Custom_Button({super.key,
    required this.text,
    required this.height,
    required this.width,
    required this.color,
    required this.textcolor,
    this.borderRadius=20,
    required this.onPressed,
    required this.textStyle
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: Center(
          child: Text(text,style: GoogleFonts.leagueSpartan(
            fontSize: 24,
            fontWeight: FontWeight.w500,
            color: textcolor,
          )),
        ),

      ),
    );
  }
}
