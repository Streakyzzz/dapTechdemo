import 'package:dap_tech/globaldata.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import './tabs/home.dart';
import './tabs/find.dart';
import './tabs/calllog/calllog.dart';
import './tabs/settings.dart';
import './tabs/user.dart';

void main() {
  runApp(MyApp());
  print(Accounts.data);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      home: Tabs(currentIndex: 0, user: User(is_login: false)),
    );
  }
}

class Tabs extends StatefulWidget {
  //为了返回Tabs时可以手动选择索引，所以设置这个必传参数
  int currentIndex;
  /*
  由于login成功后bottomnavigationbar会消失，于是用login的Get.offall处直接返回至Tabs()
  但是直接返回Tabs却无法向User内传参，所以直接设置一个User组件的变量user，使其可以再传入User对应的参数
  */
  User user = new User(is_login: false);
  Tabs({super.key, required this.currentIndex, required this.user});

  @override
  State<Tabs> createState() => _TabsState();
}

class _TabsState extends State<Tabs> {
  late List<Widget> tabs;
  @override
  void initState() {
    super.initState();
    tabs = [Home(), Calllog(), Find(), Settings(), widget.user];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: tabs[widget.currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        fixedColor: Colors.black,
        type: BottomNavigationBarType.fixed,
        currentIndex: widget.currentIndex,
        onTap: (index) {
          setState(() {
            widget.currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "首页"),
          BottomNavigationBarItem(icon: Icon(Icons.call), label: "来电记录"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "查询"),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "预警设置"),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: "我的"),
        ],
      ),
    );
  }
}
