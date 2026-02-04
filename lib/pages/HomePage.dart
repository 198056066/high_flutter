import 'dart:convert';

import 'package:desktop_multi_window/desktop_multi_window.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'TargetPage.dart';

/// 首页（跳转发起页）
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.black,
          title: const Text(
            "Flutter 跳转样式",
            style: TextStyle(color: Colors.white),
          )),
      body: SafeArea(
        child: Container(
          alignment: Alignment.center,
          color: Colors.pinkAccent,
          child: TextButton(
            onPressed: () async {
              final window = await DesktopMultiWindow.createWindow(jsonEncode({
                'args1': 'Sub window',
                'args2': 100,
                'args3': true,
                'bussiness': 'bussiness_test',
              }));
              window
                ..setFrame(const Offset(0, 0) & const Size(1280, 720))
                ..center()
                ..setTitle('Another window')
                ..show();
            },
            child: const Text(
              "跳转目标页",
              style: TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontFamily: "MicrosoftYaHei",
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
