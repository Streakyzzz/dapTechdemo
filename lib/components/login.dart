import 'package:dap_tech/main.dart';
import 'package:dap_tech/tabs/user.dart';
import 'package:flutter/material.dart';
import '../globaldata.dart';
import 'package:get/get.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final _formkey = GlobalKey<FormState>();
  final TextEditingController _numbercontroller = TextEditingController();
  final TextEditingController _passwordcontroller = TextEditingController();
  @override
  //释放controller内存
  void dispose() {
    // TODO: implement dispose

    _numbercontroller.dispose();
    _passwordcontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("登陆")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Form(
          key: _formkey,
          child: Column(
            children: [
              //手机号
              TextFormField(
                controller: _numbercontroller,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "请输入手机号",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return '手机号不能为空';
                  }

                  if (value.length != 11) {
                    return '请输入有效的手机号码';
                  }
                  //调用静态类成员函数遍历验证
                  if (!Accounts.isExist(value)) return "该手机号码未注册";
                  return null; // 验证通过
                },
              ),
              SizedBox(height: 20),
              //密码
              TextFormField(
                controller: _passwordcontroller,
                decoration: InputDecoration(
                  labelText: "请输入密码",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return '密码不能为空';
                  }

                  if (value !=
                      Accounts.data[Accounts.find(
                        _numbercontroller.text,
                      )]["password"])
                    return "密码错误！";
                  return null; // 验证通过
                },
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formkey.currentState!.validate()) {
                    Get.offAll(
                      Tabs(
                        currentIndex: 4,
                        user: User(
                          is_login: true,
                          data: Accounts
                              .data[Accounts.find(_numbercontroller.text)],
                        ),
                      ),
                    );
                  }
                },
                child: Text("登陆"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
