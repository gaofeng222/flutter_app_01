// TODO Implement this library.


class BlogPost {
  final String title;
  final String content;
  final String publishTime;
  final String author;
  final String readCount;
  final String createdAt;

  BlogPost({
    required this.title,
    required this.content,
    required this.publishTime,
    required this.author,
    required this.readCount,
    required this.createdAt,

  });
}


List<BlogPost> blogPosts = [
  BlogPost(
    title: "Flutter入门指南",
    content: "Flutter是一个强大的跨平台开发框架...",
    publishTime: "2024-01-01",
    author: "Flutter官方",
    readCount: "50",
    createdAt: "2024-01-01",
  ),
  BlogPost(
    title: "Dart语言基础",
    content: "Dart是Flutter的开发语言，具有...",
    publishTime: "2024-01-02",
    author: "Dart官方",
    readCount: "30",
    createdAt:  "2024-01-01",
  ),
  BlogPost(
    title: "ListView使用技巧",
    content: "在Flutter中使用ListView展示数据...",
    publishTime: "2024-01-03",
    author: "Flutter官方",
    readCount: "650",
    createdAt:  "2024-01-01",
  ),
  //
  BlogPost(
    title: "Flutter动画",
    content: "Flutter动画是Flutter的...",
    publishTime: "2024-01-04",
    author: "Flutter官方",
    readCount: "450",
    createdAt:  "2024-01-01",
  ),
  BlogPost(
    title: "Flutter路由",
    content: "Flutter路由是Flutter的...",
    publishTime: "2024-01-05",
    author: "Flutter官方",
    readCount: "350",
    createdAt:  "2024-01-01",
  ),
  BlogPost(
    title: "Flutter状态管理",
    content: "Flutter状态管理是Flutter的...",
    publishTime: "2024-01-06",
    author: "Flutter官方",
    readCount: "230",
    createdAt:  "2024-01-01",
  ),
  BlogPost(
    title: "Flutter网络请求",
    content: "Flutter网络请求是Flutter的...",
    publishTime: "2024-01-07",
    author: "Flutter官方",
    readCount: "1500",
    createdAt:  "2024-01-01",
  ),
];


class BannerImages {
  final String imageUrl;
  final String title;

  BannerImages({required this.imageUrl, required this.title});
}


List<BannerImages> bannerImages = [
  BannerImages(
    imageUrl: 'assets/images/banner1.jpg',
    title: 'Banner 1',
  ),
  BannerImages(
    imageUrl: 'assets/images/banner2.jpg',
    title: 'Banner 2',
  ),
  BannerImages(
    imageUrl: 'assets/images/banner3.jpg',
    title: 'Banner 3',
  ),
  BannerImages(
    imageUrl: 'assets/images/banner4.jpg',
    title: 'Banner 4',
  ),
];