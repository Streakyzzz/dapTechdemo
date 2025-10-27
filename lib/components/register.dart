import 'package:dap_tech/main.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:characters/characters.dart';
import '../globaldata.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final _formkey = GlobalKey<FormState>();
  final TextEditingController _namecontroller = TextEditingController();
  final TextEditingController _numbercontroller = TextEditingController();
  final TextEditingController _passwordcontroller = TextEditingController();
  @override
  void dispose() {
    // TODO: implement dispose
    _namecontroller.dispose();
    _numbercontroller.dispose();
    _passwordcontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text("注册")),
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

                  if (Accounts.isExist(value)) {
                    return '该手机号已经被注册了';
                  }

                  if (value.length != 11) {
                    return '请输入有效的手机号码';
                  }
                  return null; // 验证通过
                },
              ),
              SizedBox(height: 20),
              //昵称
              TextFormField(
                controller: _namecontroller,
                decoration: InputDecoration(
                  labelText: "请输入昵称",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return '昵称不能为空';
                  }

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

                  if (value.length < 6) {
                    return '密码不小于六位';
                  }
                  return null; // 验证通过
                },
              ),
              SizedBox(height: 20),
              TextFormField(
                decoration: InputDecoration(
                  labelText: "请确认密码",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (_passwordcontroller.text != value) return "前后密码不一致";
                  return null; // 验证通过
                },
              ),
              ElevatedButton(
                onPressed: () {
                  if (_formkey.currentState!.validate()) {
                    Accounts.accountsAdd(
                      _namecontroller.text,
                      _numbercontroller.text,
                      _passwordcontroller.text,
                    );
                    print(Accounts.data);
                    Get.back();
                    Get.snackbar("恭喜您", "注册成功！");
                  }
                },
                child: Text("注册"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
