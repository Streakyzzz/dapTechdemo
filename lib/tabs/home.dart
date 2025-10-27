import 'package:dap_tech/components/swiper.dart';
import 'package:dap_tech/components/timer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0XFFEFEFEF),
      appBar: AppBar(
        title: Text("首页"),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      drawer: Drawer(
        child: Column(
          children: [
            UserAccountsDrawerHeader(
              accountName: Text("刘子皓", style: TextStyle(color: Colors.blue)),
              accountEmail: Text(
                "1325895862",
                style: TextStyle(color: Colors.blue),
              ),
              currentAccountPicture: CircleAvatar(
                backgroundImage: AssetImage("lib/images/roxy1.jpg"),
              ),
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("lib/images/photo4.png"),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ],
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 20),
            Container(
              height: 150,
              width: 150,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                image: DecorationImage(
                  image: NetworkImage(
                    "https://p3.hippopx.com/preview/761/512/iceberg-ocean-antarctica-cold-snow-ice-seascape-water-nature-winter.jpg",
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: 10),
            Container(
              height: 400,
              width: 300,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text("系统已经保护您", style: TextStyle(fontSize: 28)),
                      TimerTextExample(),
                      Text("分钟", style: TextStyle(fontSize: 28)),
                    ],
                  ),
                  SizedBox(height: 100),
                  PageViewPage(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
