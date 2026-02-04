import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:test_windows/pages/SecondPage.dart';
import 'package:test_windows/router/app_pages.dart';

class Global {
  static GlobalKey<NavigatorState> navigatorKey = GlobalKey();
  static String grammarId = '';
  static String lastGrammarId = '';
}

class SecondWindows extends StatelessWidget {
  final windowArgs;

  const SecondWindows({super.key, this.windowArgs});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
        minTextAdapt: true,
        builder: (_, child) {
          return GetMaterialApp(
            title: 'Flutter Demo',
            // 核心：配置全局ThemeData，统一字体风格和颜色
            theme: ThemeData(
              primarySwatch: Colors.blue,
              // 1. Material 2 全局文本样式（基础，兼容所有Flutter版本）
              textTheme: TextTheme(
                // 大标题（如页面主标题）- 示例：微软雅黑、20号、黑色
                headlineLarge: const TextStyle(
                  fontFamily: 'MicrosoftYaHei',
                  fontSize: 20, // 结合ScreenUtil的sp单位，自动适配屏幕
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
                // 标题（如卡片标题）- 示例：微软雅黑、18号、深灰色
                titleLarge: const TextStyle(
                  fontFamily: 'MicrosoftYaHei',
                  fontSize: 15,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
                // 正文（最常用，如普通文本）- 示例：微软雅黑、16号、深灰色
                bodyLarge: TextStyle(
                  fontFamily: 'MicrosoftYaHei',
                  fontSize: 13.sp,
                  color: const Color(0xFF333333),
                ),
                // 按钮文本 - 示例：微软雅黑、16号、主色（蓝色）
                labelLarge: TextStyle(
                  fontFamily: 'MicrosoftYaHei',
                  fontSize: 10.sp,
                  color: Colors.blue,
                  fontWeight: FontWeight.w500,
                ),
              ),
              iconButtonTheme: IconButtonThemeData(
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.all(Colors.black),
                  foregroundColor: WidgetStateProperty.all(Colors.white),
                ),
              ),
              iconTheme: const IconThemeData(
                color: Colors.black,
              ),
            ),
            popGesture: true,
            // 强制开启侧滑返回（默认true，可省略）
            defaultTransition: Transition.cupertino,
            // 全局默认iOS样式（双端适配侧滑）
            initialRoute: AppPages.INITIAL,
            getPages: AppPages.routes,
            navigatorObservers: [AppPages.observer],
            navigatorKey: Global.navigatorKey,
            builder: BotToastInit(),
            home: SecondPage(windowArgs: windowArgs),
          );
        });
  }
}
