import 'package:flutter/material.dart';

/// 目标页
class TargetPage extends StatelessWidget {
  const TargetPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.black,
          title: const Text("目标页"),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context), // 返回上一页
          )),
      body: SafeArea(
          child: Container(
              alignment: Alignment.center,
              color: Colors.blueAccent,
              child: Hero(
                  tag: "imageHero", // 与首页完全一致
                  child: Image.network(
                    "https://picsum.photos/200/200",
                    width: 300,
                    height: 300,
                    fit: BoxFit.cover,
                  )))),
    );
  }
}
