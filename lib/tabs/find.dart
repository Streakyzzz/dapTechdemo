import 'dart:ui';

import 'package:flutter/material.dart';

class Find extends StatefulWidget {
  const Find({super.key});

  @override
  State<Find> createState() => _FindState();
}

class _FindState extends State<Find> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0XFFEFEFEF),
      appBar: AppBar(
        title: Text("查询"),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Container(
            height: 600,
            width: double.infinity,
            margin: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: CircleProgressBar(),
          ),
        ],
      ),
    );
  }
}

class CircleProgressBar extends StatefulWidget {
  const CircleProgressBar({super.key});
  @override
  State<CircleProgressBar> createState() => _CircleProgressBarState();
}

class _CircleProgressBarState extends State<CircleProgressBar> {
  double _rate = 1;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            Container(
              height: 200,
              width: 200,
              margin: EdgeInsets.all(20),
              child: CircularProgressIndicator(
                value: _rate,
                color: Colors.red,
                strokeWidth: 40,
              ),
            ),
            Positioned(
              bottom: 150,

              right: 0,
              left: 0,
              child: Text(
                "诈骗电话",
                style: TextStyle(
                  color: const Color.fromARGB(255, 242, 186, 33),
                  fontWeight: FontWeight.bold,
                  fontSize: 40,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 20),
        SizedBox(
          height: 40,
          width: 200,
          child: TextField(
            decoration: InputDecoration(
              labelText: "诈骗电话概率",
              hintText: "风险概率",
              suffixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
            onSubmitted: (index) {
              setState(() {
                _rate = double.parse(index) / 100;
              });
            },
          ),
        ),
      ],
    );
  }
}
