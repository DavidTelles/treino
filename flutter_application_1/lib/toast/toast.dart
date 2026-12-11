import 'package:flutter/material.dart';
import 'package:flutter_application_1/styles/styles.dart';
import 'package:fluttertoast/fluttertoast.dart';

class MyToast {
  static get(String msg) {
    return Fluttertoast.showToast(
      msg: msg,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 1,
      backgroundColor: Cores.verde,
      textColor: Colors.white,
      fontSize: 16.0,
    );
  }

  static erro(String msg) {
    return Fluttertoast.showToast(
      msg: msg,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 1,
      backgroundColor: Colors.red,
      textColor: Colors.white,
      fontSize: 16.0,
    );
  }

  static snackbar(String msg, BuildContext context) {
    return ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Cores.verde,
        content: Text(msg, style: TextStyle(fontSize: 18, color: Colors.white)),
      ),
    );
  }
}
