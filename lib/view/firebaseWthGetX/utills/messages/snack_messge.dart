import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SnackMessge
{
 static successMessages(String title,String message)
 {
   Get.snackbar(title, message);
 }
 static errorMessages(String title,String message)
 {
   Get.snackbar(title, message);
 }
}