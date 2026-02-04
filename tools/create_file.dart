import 'dart:io';

/// 便捷工具：创建新页面并自动配置路由
/// 
/// 使用方法：
///   在项目根目录下运行：dart tools/create_file.dart
///   或者：dart run tools/create_file.dart
void main() async {
  print('🚀 开始创建新页面...\n');

  try {
    // 1. 获取用户输入
    print('请输入页面名称（中文，将显示在首页按钮上）：');
    final pageName = stdin.readLineSync()?.trim() ?? '';
    if (pageName.isEmpty) {
      print('❌ 页面名称不能为空');
      exit(1);
    }

    // 2. 生成相关名称
    final className = _generateClassName(pageName);
    final routeName = _generateRouteName(className);
    final routePath = _generateRoutePath(routeName);
    final fileName = '$className.dart';
    final filePath = 'lib/pages/$fileName';

    print('\n📋 生成的信息：');
    print('  页面名称: $pageName');
    print('  类名: $className');
    print('  路由常量: $routeName');
    print('  路由路径: $routePath');
    print('  文件路径: $filePath\n');

    // 3. 检查文件是否已存在
    final pageFile = File(filePath);
    if (await pageFile.exists()) {
      print('❌ 页面文件已存在: $filePath');
      print('💡 请删除现有文件或使用不同的页面名称');
      exit(1);
    }

    // 3.5 确认是否继续
    print('⚠️  即将进行以下操作：');
    print('  1. 创建页面文件: $filePath');
    print('  2. 更新 app_routes.dart (添加路由常量)');
    print('  3. 更新 app_pages.dart (添加路由配置)');
    print('  4. 更新 main.dart (添加首页按钮)');
    print('\n确认继续？(y/n): ');
    final confirm = stdin.readLineSync()?.trim().toLowerCase() ?? '';
    if (confirm != 'y' && confirm != 'yes') {
      print('❌ 已取消操作');
      exit(0);
    }
    print('');

    // 4. 创建页面文件
    await _createPageFile(filePath, className, pageName);
    print('✅ 已创建页面文件: $filePath');

    // 5. 更新 app_routes.dart
    await _updateAppRoutes(routeName, routePath, pageName);
    print('✅ 已更新 app_routes.dart');

    // 6. 更新 app_pages.dart
    await _updateAppPages(className, routeName, pageName);
    print('✅ 已更新 app_pages.dart');

    // 7. 更新 main.dart
    await _updateMainDart(pageName, routeName);
    print('✅ 已更新 main.dart');

    print('\n🎉 完成！新页面已创建并配置完成。');
    print('💡 提示：运行应用后即可在首页看到新按钮。\n');

  } catch (e, stackTrace) {
    print('❌ 创建失败: $e');
    print(stackTrace);
    exit(1);
  }
}

/// 根据中文名称生成类名（驼峰命名）
/// 例如: "测试页面" -> "TestPage"
String _generateClassName(String pageName) {
  // 检查是否包含中文字符
  final hasChinese = RegExp(r'[\u4e00-\u9fa5]').hasMatch(pageName);
  
  if (hasChinese) {
    // 如果包含中文，提示用户输入英文类名
    print('\n💡 检测到中文输入，请输入英文类名（例如: TestPage 或 Test）：');
    final className = stdin.readLineSync()?.trim() ?? '';
    if (className.isEmpty) {
      throw Exception('类名不能为空');
    }
    // 确保首字母大写，如果末尾没有Page则添加
    var result = className[0].toUpperCase() + (className.length > 1 ? className.substring(1) : '');
    if (!result.endsWith('Page')) {
      result += 'Page';
    }
    return result;
  } else {
    // 如果不包含中文，直接使用并转换为驼峰命名
    final words = pageName.split(RegExp(r'[\s_-]+'));
    var className = words.map((word) {
      if (word.isEmpty) return '';
      return word[0].toUpperCase() + (word.length > 1 ? word.substring(1).toLowerCase() : '');
    }).join('');
    // 确保以Page结尾
    if (!className.endsWith('Page')) {
      className += 'Page';
    }
    return className;
  }
}

/// 生成路由常量名
/// 例如: "TestPage" -> "TestPage"
String _generateRouteName(String className) {
  return className;
}

/// 生成路由路径
/// 例如: "TestPage" -> "/testPage", "MyTestPage" -> "/myTestPage"
String _generateRoutePath(String routeName) {
  // 将大驼峰转换为小驼峰路径格式
  if (routeName.isEmpty) return '/';
  
  // 移除末尾的 "Page"
  var name = routeName.replaceAll('Page', '');
  if (name.isEmpty) name = 'home';
  
  // 将首字母转为小写，保持其余部分不变（小驼峰格式）
  if (name.isEmpty) return '/';
  return '/${name[0].toLowerCase()}${name.length > 1 ? name.substring(1) : ''}';
}

/// 创建页面文件
Future<void> _createPageFile(String filePath, String className, String pageName) async {
  final content = '''import 'package:flutter/material.dart';

class $className extends StatefulWidget {
  const $className({super.key});

  @override
  State<$className> createState() => _${className}State();
}

class _${className}State extends State<$className> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('$pageName'),
      ),
      body: Container(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Text(
                '欢迎来到 $pageName',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 20),
              Text(
                '这是一个新创建的页面',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
''';
  final file = File(filePath);
  await file.writeAsString(content);
}

/// 更新 app_routes.dart
Future<void> _updateAppRoutes(String routeName, String routePath, String pageName) async {
  final file = File('lib/router/app_routes.dart');
  if (!await file.exists()) {
    throw Exception('app_routes.dart 文件不存在');
  }

  var content = await file.readAsString();
  
  // 在最后一个路由常量后添加新路由（在类结束之前）
  // 查找最后一个路由常量的位置，但要在类结束之前
  final routeConstantPattern = RegExp(r"  static const \w+ = '[^']+';");
  final matches = routeConstantPattern.allMatches(content).toList();
  
  if (matches.isEmpty) {
    throw Exception('无法找到路由常量定义');
  }
  
  final lastMatch = matches.last;
  final insertPosition = lastMatch.end;
  
  // 生成新路由常量（使用中文页面名称作为注释）
  final newRoute = '\n\n  /// $pageName\n  static const $routeName = \'$routePath\';';
  
  // 插入新路由
  content = content.substring(0, insertPosition) + newRoute + content.substring(insertPosition);
  
  await file.writeAsString(content);
}

/// 更新 app_pages.dart
Future<void> _updateAppPages(String className, String routeName, String pageName) async {
  final file = File('lib/router/app_pages.dart');
  if (!await file.exists()) {
    throw Exception('app_pages.dart 文件不存在');
  }

  var content = await file.readAsString();
  
  // 1. 添加 import（如果还没有）
  final importPath = "import 'package:test_windows/pages/$className.dart';";
  if (!content.contains("import 'package:test_windows/pages/$className.dart';")) {
    // 在最后一个 import 后添加（在 part 语句之前）
    final importPattern = RegExp(r"import '[^']+';");
    final imports = importPattern.allMatches(content).toList();
    if (imports.isNotEmpty) {
      final lastImport = imports.last;
      final insertPosition = lastImport.end;
      content = '${content.substring(0, insertPosition)}\n$importPath${content.substring(insertPosition)}';
      } else {
      // 如果没有找到 import，在文件开头添加
      final partPattern = RegExp(r"part 'app_routes.dart';");
      final partMatch = partPattern.firstMatch(content);
      if (partMatch != null) {
        content = '${content.substring(0, partMatch.start)}$importPath\n${content.substring(partMatch.start)}';
      }
    }
  }
  
  // 2. 在 routes 列表中添加新页面
  // 查找 routes 列表的结束位置
  final routesListPattern = RegExp(r"static final List<GetPage> routes = \[");
  final routesListMatch = routesListPattern.firstMatch(content);
  if (routesListMatch == null) {
    throw Exception('无法找到 routes 列表定义');
  }
  
  // 找到 routes 列表的开始位置
  final routesStart = routesListMatch.end;
  // 找到 routes 列表的结束位置（匹配第一个 ];）
  var bracketCount = 1;
  var routesEnd = routesStart;
  for (var i = routesStart; i < content.length && bracketCount > 0; i++) {
    if (content[i] == '[') bracketCount++;
    if (content[i] == ']') bracketCount--;
    if (bracketCount == 0) {
      routesEnd = i;
      break;
    }
  }
  
  if (bracketCount != 0) {
    throw Exception('无法找到 routes 列表的结束位置');
  }
  
  // 提取 routes 列表内容（用于查找最后一个 GetPage）
  final routesContent = content.substring(routesStart, routesEnd);
  
  // 查找所有 GetPage( 的位置
  final getPageStartPattern = RegExp(r"    GetPage\(");
  final getPageStarts = getPageStartPattern.allMatches(routesContent).toList();
  
  if (getPageStarts.isEmpty) {
    throw Exception('无法找到 GetPage 定义');
  }
  
  // 找到最后一个 GetPage 的位置
  final lastGetPageStart = getPageStarts.last;
  final getPageStartPos = lastGetPageStart.start;
  
  // 从 GetPage( 开始，找到匹配的结束括号
  var parenCount = 1; // 已经有一个开括号
  var getPageEndPos = getPageStartPos + lastGetPageStart.group(0)!.length;
  for (var i = getPageEndPos; i < routesContent.length && parenCount > 0; i++) {
    if (routesContent[i] == '(') parenCount++;
    if (routesContent[i] == ')') parenCount--;
    if (parenCount == 0) {
      getPageEndPos = i + 1;
      break;
    }
  }
  
  if (parenCount != 0) {
    throw Exception('无法找到 GetPage 的结束括号');
  }
  
  // 跳过 GetPage 后面的逗号、换行和空白字符
  while (getPageEndPos < routesContent.length) {
    final char = routesContent[getPageEndPos];
    if (char == ',' || char == '\n' || char == '\r' || char == ' ' || char == '\t') {
      getPageEndPos++;
      } else {
      break;
    }
  }
  
  // 计算绝对插入位置
  final absoluteInsertPos = routesStart + getPageEndPos;
  
  // 生成路由注释和 GetPage（使用中文页面名称作为注释）
  final newGetPage = '''
    
    /// $pageName
    GetPage(
      transitionDuration: const Duration(milliseconds: 0),
      name: AppRoutes.$routeName,
      page: () => const $className(),
      // binding: ServerBinding(),
    ),
''';
  
  // 插入新路由（在 routes 列表结束之前）
  content = content.substring(0, absoluteInsertPos) + newGetPage + content.substring(absoluteInsertPos);
  
  await file.writeAsString(content);
}

/// 更新 main.dart
Future<void> _updateMainDart(String pageName, String routeName) async {
  final file = File('lib/main.dart');
  if (!await file.exists()) {
    throw Exception('main.dart 文件不存在');
  }

  var content = await file.readAsString();
  
  // 1. 在 buttonList 中添加按钮名称
  // 匹配整个列表定义，包括换行
  final buttonListStartPattern = RegExp(r"List<String> buttonList = \[");
  final buttonListStartMatch = buttonListStartPattern.firstMatch(content);
  if (buttonListStartMatch == null) {
    throw Exception('无法找到 buttonList 定义');
  }
  
  // 找到列表开始位置
  final listStart = buttonListStartMatch.end;
  // 找到列表结束位置（匹配第一个 ];）
  var bracketCount = 1;
  var listEnd = listStart;
  for (var i = listStart; i < content.length && bracketCount > 0; i++) {
    if (content[i] == '[') bracketCount++;
    if (content[i] == ']') bracketCount--;
    if (bracketCount == 0) {
      listEnd = i;
      break;
    }
  }
  
  if (bracketCount != 0) {
    throw Exception('无法找到 buttonList 的结束位置');
  }
  
  // 提取列表内容
  final buttonListContent = content.substring(listStart, listEnd);
  // 找到最后一个按钮项的位置（在最后一个 ' 之后）
  final lastButtonPattern = RegExp(r"    '[^']+'");
  final lastButtonMatches = lastButtonPattern.allMatches(buttonListContent).toList();
  if (lastButtonMatches.isEmpty) {
    throw Exception('无法找到按钮列表项');
  }
  
  final lastButtonMatch = lastButtonMatches.last;
  final relativeInsertPos = lastButtonMatch.end;
  final absoluteInsertPos = listStart + relativeInsertPos;
  
  // 构建新的列表内容
  final newButtonItem = ',\n    \'$pageName\'';
  final updatedContent = content.substring(0, absoluteInsertPos) + 
      newButtonItem + 
      content.substring(absoluteInsertPos);
  content = updatedContent;
  
  // 2. 在 pageList 中添加路由（需要重新计算位置，因为 content 已经改变）
  final pageListStartPattern = RegExp(r"List<String> pageList = \[");
  final pageListStartMatch = pageListStartPattern.firstMatch(content);
  if (pageListStartMatch == null) {
    throw Exception('无法找到 pageList 定义');
  }
  
  final pageListStart = pageListStartMatch.end;
  bracketCount = 1;
  var pageListEnd = pageListStart;
  for (var i = pageListStart; i < content.length && bracketCount > 0; i++) {
    if (content[i] == '[') bracketCount++;
    if (content[i] == ']') bracketCount--;
    if (bracketCount == 0) {
      pageListEnd = i;
      break;
    }
  }
  
  if (bracketCount != 0) {
    throw Exception('无法找到 pageList 的结束位置');
  }
  
  final pageListContent = content.substring(pageListStart, pageListEnd);
  final lastPagePattern = RegExp(r"    AppRoutes\.\w+");
  final lastPageMatches = lastPagePattern.allMatches(pageListContent).toList();
  if (lastPageMatches.isEmpty) {
    throw Exception('无法找到路由列表项');
  }
  
  final lastPageMatch = lastPageMatches.last;
  final pageRelativeInsertPos = lastPageMatch.end;
  final pageAbsoluteInsertPos = pageListStart + pageRelativeInsertPos;
  
  final newPageItem = ',\n    AppRoutes.$routeName';
  content = content.substring(0, pageAbsoluteInsertPos) + 
      newPageItem + 
      content.substring(pageAbsoluteInsertPos);
  
  await file.writeAsString(content);
}

/// 生成路由注释
String _generateRouteComment(String routeName) {
  // 将驼峰命名转换为可读的描述
  // 例如: "TestPage" -> "Test Page"
  var name = routeName.replaceAll('Page', '');
  if (name.isEmpty) return '首页';
  
  // 在大写字母前添加空格（除了第一个字符）
  final buffer = StringBuffer();
  for (int i = 0; i < name.length; i++) {
    final char = name[i];
    if (i > 0 && char == char.toUpperCase() && char != char.toLowerCase()) {
      buffer.write(' ');
    }
    buffer.write(char);
  }
  return buffer.toString();
}
