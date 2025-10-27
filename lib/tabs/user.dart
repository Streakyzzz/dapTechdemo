import 'package:dap_tech/components/login.dart';
import 'package:dap_tech/components/register.dart';
import '../components/update.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:characters/characters.dart';

class User extends StatefulWidget {
  //创建可选择传入的类成员。利用is_login判断登陆状态
  bool is_login;
  //利用data接受globaldata列表中那个登陆的成员信息
  Map<String, String>? data = new Map();
  User({super.key, required this.is_login, this.data});

  @override
  State<User> createState() => _UserState();
}

class _UserState extends State<User> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0XFFEFEFEF),
      appBar: AppBar(
        title: Text("我的"),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      body: ListView(
        children: [
          Card(
            color: Colors.white,
            elevation: 20,
            margin: EdgeInsets.all(20),
            child: Column(
              children: [
                SizedBox(height: 10),
                Row(
                  children: [
                    SizedBox(width: 10),
                    Container(
                      height: 80,
                      width: 80,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(width: 2, color: Colors.blue),
                      ),
                      child: Center(
                        //跳转登陆界面
                        child: widget.is_login
                            //利用三目运算符借助中间布尔变量
                            ? Text(
                                widget.data!["name"]!.characters.last,
                                style: TextStyle(
                                  fontSize: 20,
                                  color: Colors.blue,
                                ),
                              )
                            : TextButton(
                                onPressed: () {
                                  Get.to(Login());
                                },
                                child: Text("未登录"),
                              ),
                      ),
                    ),
                    Column(
                      children: [
                        widget.is_login
                            ? Text(
                                widget.data!["name"]!,
                                style: TextStyle(
                                  fontSize: 25,
                                  fontWeight: FontWeight.bold,
                                ),
                              )
                            : SizedBox(width: 5),
                        widget.is_login
                            ? Text(widget.data!["number"]!)
                            : SizedBox(width: 5),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Divider(),
                //文字按钮，跳转注册
                //利用布尔变量实现页面不同效果
                widget.is_login
                    ? TextButton(
                        onPressed: () {
                          setState(() {
                            widget.is_login = false;
                          });
                        },
                        child: Text("注销"),
                      )
                    : TextButton(
                        onPressed: () {
                          Get.to(Register());
                        },
                        child: Text(
                          "去注册？体验更多功能",
                          style: TextStyle(fontSize: 10, color: Colors.blue),
                        ),
                      ),
              ],
            ),
          ),
          SizedBox(height: 36),
          Divider(),
          ListTile(
            tileColor: Colors.white,
            leading: Icon(Icons.update),
            title: Text("检查更新"),
            trailing: Icon(Icons.arrow_right),
            onTap: () {
              Get.to(UpdateExamine());
            },
          ),
        ],
      ),
    );
  }
}
