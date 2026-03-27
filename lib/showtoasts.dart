import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

show (String info){
  Fluttertoast.showToast(
      msg: info,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 1,
      backgroundColor: Colors.grey,
      textColor: Colors.white,
      fontSize: 16.0
  );
  print("yyy");
}