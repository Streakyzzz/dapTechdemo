import 'package:flutter/material.dart';
import 'package:characters/characters.dart';

class RecordList extends StatefulWidget {
  const RecordList({super.key});

  @override
  State<RecordList> createState() => _RecordListState();
}

class _RecordListState extends State<RecordList> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: Color(0XFFEFEFEF)),

      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Colors.white,
            ),
            margin: EdgeInsets.all(20),
            padding: EdgeInsets.all(20),

            width: double.infinity,
            child: Column(
              children: [
                Row(
                  spacing: 1,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    OutlinedButton(
                      onPressed: () {},
                      child: Text(
                        "全部记录",
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    OutlinedButton(
                      onPressed: () {},
                      child: Text(
                        "近七天",
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    OutlinedButton(
                      onPressed: () {},
                      child: Text(
                        "近一个月",
                        style: TextStyle(
                          fontSize: 5,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    OutlinedButton(
                      onPressed: () {},
                      child: Text(
                        "选择起止时间",
                        style: TextStyle(
                          fontSize: 5,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Contacks(name: "杨小黑", number: "12345678900"),
                Divider(),
                Stranger(number: "11111111111"),
                Divider(),
                Cheat(number: "11111111111"),
                Divider(),
                Contacks(name: "刘子皓", number: "13258951862"),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class Contacks extends StatelessWidget {
  final String name;
  final String number;
  const Contacks({super.key, required this.name, required this.number});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          height: 50,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.black, width: 1.0),
          ),
          child: ListTile(
            leading: Container(
              height: 35,
              width: 35,
              decoration: BoxDecoration(
                color: Colors.white, // 容器背景色
                shape: BoxShape.circle, // 圆形
                border: Border.all(
                  color: Colors.black, // 边框颜色
                  width: 2,
                ),
              ),
              child: Center(
                child: Text(
                  name.characters.last,
                  style: TextStyle(fontSize: 14),
                ),
              ),
            ),
            title: Text(name),
            subtitle: Text(number),
          ),
        ),
        Positioned(child: Text("2025.10.01-19:24"), right: 5),
      ],
    );
  }
}

class Stranger extends StatelessWidget {
  final String number;
  const Stranger({super.key, required this.number});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          height: 50,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.black, width: 1.0),
          ),
          child: ListTile(
            leading: Container(
              height: 35,
              width: 35,
              decoration: BoxDecoration(
                color: Colors.white, // 容器背景色
                shape: BoxShape.circle, // 圆形
                border: Border.all(
                  color: Colors.black, // 边框颜色
                  width: 2,
                ),
              ),
              child: Center(child: Text("?", style: TextStyle(fontSize: 18))),
            ),
            title: Text("陌生号码"),
            subtitle: Text(number),
          ),
        ),
        Positioned(child: Text("2025.10.01-19:24"), right: 5),
        Positioned(
          bottom: 5,
          right: 2,
          child: Row(
            children: [
              ElevatedButton(onPressed: () {}, child: Text("新增联系人")),
              ElevatedButton(onPressed: () {}, child: Text("号码标记")),
            ],
          ),
        ),
      ],
    );
  }
}

class Cheat extends StatelessWidget {
  final String number;
  const Cheat({super.key, required this.number});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          height: 50,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.black, width: 1.0),
          ),
          child: ListTile(
            leading: Container(
              height: 35,
              width: 35,
              decoration: BoxDecoration(
                color: Colors.white, // 容器背景色
                shape: BoxShape.circle, // 圆形
                border: Border.all(
                  color: Colors.black, // 边框颜色
                  width: 2,
                ),
              ),
              child: Center(
                child: Text(
                  "!",
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            title: Text("诈骗电话"),
            subtitle: Text(number),
          ),
        ),
        Positioned(right: 5, child: Text("2025.10.01-19:24")),
      ],
    );
  }
}
