import 'package:dap_tech/tabs/calllog/record.dart';
import 'package:flutter/material.dart';

class Calllog extends StatefulWidget {
  const Calllog({super.key});

  @override
  State<Calllog> createState() => _CalllogState();
}

class _CalllogState extends State<Calllog> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0XFFEFEFEF),
      appBar: AppBar(
        title: Text("来电记录"),
        centerTitle: true,
        backgroundColor: Colors.white,

        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(child: Text("全部来电")),
            Tab(child: Text("联系人来电")),
            Tab(child: Text("骚扰电话来电")),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [RecordList(), RecordList(), RecordList()],
      ),
    );
  }
}
