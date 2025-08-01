import 'package:flutter/material.dart';
import 'package:flutter_swiper_view/flutter_swiper_view.dart';
import '../mock/BlogPostData.dart';



class HomeMainPage extends StatefulWidget {
  const HomeMainPage({super.key});
  static const  String title = "首页";
  @override
  State<HomeMainPage> createState() => _HomeMainPageState();
}

class _HomeMainPageState extends State<HomeMainPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: 150.0,
              color: Colors.blue,
              child: Swiper(
              itemBuilder: (context, index){
                final banner = bannerImages[index];
                  return Container(
                    height: 150.0,
                    width: double.infinity,
                    // color: Colors.red,
                    child: Image.asset(banner.imageUrl, fit: BoxFit.cover,),
                  );
                },
                itemCount: bannerImages.length,
                pagination: const SwiperPagination(),
                control: const SwiperControl(),
                autoplay: true,
              ),
            ),
            Expanded(child: ListView.builder(itemBuilder: (context,index){
              return _listItemView(context,index);
            },
            itemCount: blogPosts.length,))
          ]
        ),
      ),
    );
  }

  Widget _listItemView(ctx,index){
    final item = blogPosts[index];
    return  GestureDetector(onTap: () => {
      print("点击了第$index个")
      // Navigator.push(ctx, MaterialPageRoute(builder: (context){
      //   return WebViewPage(title: "首页跳转来的页面",);
      // }))
    }, child: Container(
          margin: EdgeInsets.only(left: 15.0,top:10.0,right: 15.0,bottom: 10.0),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(border: Border.all(color: Colors.grey,width: 0.5),
          borderRadius: BorderRadius.all(Radius.circular(5.0))),
          child: Column(children: [
            Row(
              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ClipRRect(borderRadius: BorderRadius.all(Radius.circular(20.0)),
                child: Image.network("https://gimg2.baidu.com/image_search/src=http%3A%2F%2Fimg.ivsky.com%2Fimg%2Ftupian%2Ft%2F201801%2F30%2Fpanghuhu_de_maomai-007.jpg&refer=http%3A%2F%2Fimg.ivsky.com&app=2002&size=f9999,10000&q=a80&n=0&g=0n&fmt=auto?sec=1756535518&t=c6febe800c7eeb0391162451f226cc7c",
                      width: 38.50,
                      height: 38.50,
                      fit: BoxFit.cover,
                    ),
                ),
                SizedBox(width: 10.0),
                Text(item.author,style: TextStyle(fontSize: 16.0),),
                Expanded(flex:1,child: Text("")),
                // Text(item.createdAt),
                Padding(padding:EdgeInsets.only(right: 10.0,left: 10.0),
                child: Text("阅读 ${item.readCount}"),),
                Text("置顶",style:TextStyle(color: Colors.blue,fontWeight: FontWeight.bold)),
              ],
            ),
            SizedBox(height: 8.0,),
            Row(
              
              children: [
                Text(item.title,
                  // 左对齐
                  textAlign: TextAlign.left,
                ),
              ]
            ),
            SizedBox(height: 10.0),
            Row(children: [
              Text('分类',style:TextStyle(fontSize: 14.0,color:Colors.green,fontWeight: FontWeight.bold)),
              Expanded(flex:1,child: Text("")),
              Image.asset("assets/images/collection.png",width: 20.0,height: 20.0,)
            ],)
          ])
      ));
    }
}