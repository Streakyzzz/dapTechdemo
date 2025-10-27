import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';
import './version_tools.dart';
import 'package:http/http.dart' as http; // 导入http插件，别名http好调用
import 'dart:convert'; // 用来解析服务器返回的JSON数据（像把“密码”翻译成“明文”）

// 问服务器最新版本的函数（参数：服务器地址，比如上面的JSON地址）
Future<Map<String, dynamic>?> getServerVersion(String serverUrl) async {
  try {
    // 1. 用http.get()访问服务器地址（相当于打开浏览器输网址）
    http.Response response = await http.get(Uri.parse(serverUrl));

    // 2. 检查是否访问成功（状态码200=成功，就像网页能正常打开）
    if (response.statusCode == 200) {
      // 3. 把服务器返回的“JSON字符串”翻译成Dart能看懂的Map（键值对）
      Map<String, dynamic> serverData = jsonDecode(response.body);

      print("服务器最新版本：${serverData['latestVersion']}");
      print("更新说明：${serverData['updateMsg']}");
      return serverData; // 返回拿到的数据，供后续使用
    } else {
      print("访问服务器失败，错误码：${response.statusCode}");
      return null; // 失败就返回空
    }
  } catch (e) {
    print("网络出问题了：$e"); // 比如没网、地址错了
    return null;
  }
}

class UpdateExamine extends StatefulWidget {
  const UpdateExamine({super.key});

  @override
  State<UpdateExamine> createState() => _UpdateExamineState();
}

class _UpdateExamineState extends State<UpdateExamine> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("检查更新")),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        margin: EdgeInsets.all(10),
        child: Column(
          children: [
            Image.asset("lib/images/photo5.png"),
            ListTile(
              title: Text("版本号", style: TextStyle(fontSize: 24)),
              subtitle: Text(PackageInfo.version),
            ),
          ],
        ),
      ),
    );
  }
}
