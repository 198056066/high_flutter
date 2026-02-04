import 'dart:convert';

import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:test_windows/SecondWindows/second_windows.dart';
import 'package:test_windows/router/app_pages.dart';

void main(List<String>? args) async {

  // 核心判断：区分主窗口和子窗口
  // 子窗口启动时，args会携带创建窗口时传入的参数（json字符串），主窗口args为空
  if (args != null && args.isNotEmpty) {
    WidgetsFlutterBinding.ensureInitialized();
    // 解析创建窗口时传入的json参数（可选，可在子窗口中使用）
    final Map<String, dynamic> windowArgs = jsonDecode(args.last);
    runApp(SecondWindows(
      windowArgs: windowArgs, // 传递参数到子窗口页面（可选）
    ));
  } else {
    // 主窗口逻辑：无参数，加载HomePage
    runApp(const MyApp());
  }
}

class Global {
  static GlobalKey<NavigatorState> navigatorKey = GlobalKey();
  static String grammarId = '';
  static String lastGrammarId = '';
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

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
            home: const MyHomePage(title: 'Flutter Demo Home Page'),
          );
        });
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<String> buttonList = [
    'target',
    'home',
    'second',
  ];
  List<String> pageList = [
    AppRoutes.TargetPage,
    AppRoutes.HomePage,
    AppRoutes.SecondPage,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: Container(
        padding: const EdgeInsets.all(10),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4, crossAxisSpacing: 40, mainAxisSpacing: 40, childAspectRatio: 4),
          itemCount: buttonList.length,
          itemBuilder: (BuildContext context, int index) {
            return InkWell(
                child: Container(
                    alignment: Alignment.center,
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Text(
                      buttonList[index],
                      style: TextStyle(fontSize: 8.w, color: Colors.white),
                    )),
                onTap: () {
                  handleNav(name: pageList[index]);
                });
          },
        ),
      ),
    );
  }

  handleNav({name, arguments}) {
    Get.toNamed(name, arguments: arguments)!.then((value) {
      BotToast.showText(text: "正在进入页面~");
    });
  }
}
