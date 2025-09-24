import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:newapp/components/colors.dart';
class CustomContainer extends StatelessWidget {
  final double height;
  final void width;
  final Color color;
  // final String margen;
   final double borderRadius;
   final String border;
  const CustomContainer({super.key,
     this.borderRadius=20,
    required this.border,
    required this.height,
    required this.width,
    required this.color,

  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: MediaQuery.of(context).size.width*0.9,
       color: color,
      decoration: BoxDecoration(
        border: Border.all(color: color),
      ),
        // borderRadius:
    );
  }
}








