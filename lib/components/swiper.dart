import 'package:flutter/material.dart';

class PageViewPage extends StatefulWidget {
  const PageViewPage({super.key});

  @override
  State<PageViewPage> createState() => _PageViewPageState();
}

class _PageViewPageState extends State<PageViewPage> {
  List<Widget> pageList = [];
  @override
  void initState() {
    super.initState();
    List listData = [
      {"imageUrl": "lib/images/photo1.png"},
      {"imageUrl": "lib/images/photo2.png"},
      {"imageUrl": "lib/images/photo3.png"},
    ];
    for (int i = 0; i < listData.length; i++) {
      pageList.add(PicturePage(url: listData[i]["imageUrl"]));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Swiper(pageList: pageList);
  }
}

class PicturePage extends StatelessWidget {
  final String url;
  final double width;
  final double height;
  const PicturePage({
    super.key,
    required this.url,
    this.width = double.infinity,
    this.height = 200,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(width: width, height: height, child: Image.asset(url));
  }
}

class Swiper extends StatefulWidget {
  final double width;
  final double height;
  final List<Widget> pageList;
  const Swiper({
    super.key,
    this.width = double.infinity,
    this.height = 200,
    required this.pageList,
  });

  @override
  State<Swiper> createState() => _SwiperState();
}

class _SwiperState extends State<Swiper> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      width: widget.width,
      child: PageView.builder(
        itemCount: 10000,
        itemBuilder: (context, index) {
          return widget.pageList[index % (widget.pageList.length)];
        },
      ),
    );
  }
}
