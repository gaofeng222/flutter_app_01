import 'package:flutter/material.dart';
import 'package:flutter_app_01/pages/Login/index.dart';
import 'package:flutter_app_01/pages/Page404.dart';
import 'package:flutter_app_01/pages/home_page.dart';
import 'package:flutter_app_01/pages/msg_detail_page.dart';
import 'package:flutter_app_01/pages/tabs/message.dart';
import 'package:flutter_app_01/pages/tdDesignPage.dart';
import 'package:get/get.dart';

final Map routes = {
  '/': (context) => const HomePage(),
  '/login': (context) => const LoginPage(),
  '/message': (context) => const MessagePage(),
  '/message-detail': (context,{arguments}) => MessageDetailPage(arguments:arguments),
  '/design-td': (context) => const TdDesignPage(),
};
void main() =>  runApp(const MyWidget());
class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      // debugShowCheckedModeBanner:false,
      theme: ThemeData(
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blueAccent,
          foregroundColor: Colors.white,
        ),
      ),
      // home:HomePage(),
      initialRoute: '/',
      onGenerateRoute: (RouteSettings settings) {
        // 统一处理
        final String? name = settings.name;
        final Function? pageContentBuilder = routes[name];

        if(pageContentBuilder == null){
          return MaterialPageRoute(
              builder: (context) => Page404()
           );
        }
        if (pageContentBuilder != null) {
          if (settings.arguments != null) {
            final Route route = MaterialPageRoute(
                builder: (context) =>
                    pageContentBuilder(context, arguments: settings.arguments));
            return route;
          } else {
            final Route route = MaterialPageRoute(
                builder: (context) => pageContentBuilder(context));
            return route;
          }
        }
        return null;
      },
      );
  }
}
