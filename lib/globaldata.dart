import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Accounts {
  static List<Map<String, String>> data = [];
  static void accountsAdd(String name, String number, String password) {
    data.add({"name": name, "number": number, "password": password});
  }

  static bool isExist(String number) {
    for (int i = 0; i < data.length; i++) {
      if (number == data[i]["number"]) {
        return true;
      }
    }
    return false;
  }

  //查找账号位置，因为先用isExist函数就不用担心找不到
  static int find(String number) {
    for (int i = 0; i < data.length; i++) {
      if (number == data[i]["number"]) {
        return i;
      }
    }
    return -1;
  }
}
