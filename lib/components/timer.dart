import 'dart:async';
import 'package:flutter/material.dart';

class TimerTextExample extends StatefulWidget {
  @override
  _TimerTextExampleState createState() => _TimerTextExampleState();
}

class _TimerTextExampleState extends State<TimerTextExample> {
  int _minutes = 0;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(Duration(minutes: 1), (timer) {
      setState(() {
        _minutes++;
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      ' $_minutes ',
      style: TextStyle(fontSize: 40, color: Colors.blue),
    );
  }
}
