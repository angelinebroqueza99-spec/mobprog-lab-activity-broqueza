import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

class Post {
  final String userName;
  final String content;
  final String date;
  final int likes;
  final bool hasImage;
  final String avatarUrl;
  final String? imageUrl;

  const Post({
    required this.userName,
    required this.content,
    required this.date,
    required this.likes,
    required this.hasImage,
    required this.avatarUrl,
    this.imageUrl,
  });
}

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  static const List<Post> _posts = [
    Post(
      userName: 'Angeline Broqueza',
      content:
          'Finally finished all Laboratory Activities! Makakanood na rin ng Kdrama after a long time :)',
      date: 'December 4',
      likes: 134,
      hasImage: false,
      avatarUrl: 'assets/images/avatar1.png',
    ),
    Post(
      userName: 'Gehlee Dangca',
      content: 'Sunset at the NU campus after class today.',
      date: 'December 3',
      likes: 200,
      hasImage: true,
      avatarUrl: 'assets/images/avatar2.png',
      imageUrl: 'assets/images/campus.png',
    ),
    Post(
      userName: 'Do Kyungsoo',
      content: ':)',
      date: 'December 3',
      likes: 98,
      hasImage: true,
      avatarUrl: 'assets/images/avatar3.jpg',
      imageUrl: 'assets/images/darling.png',
    ),
    Post(
      userName: 'EXO',
      content:
          'EXO-Ls, the wait is over! 🐻🐥 Kai and Sehun are finally making their unit debut as EXO-KAISE! Their new release "Waking Up The City" is here. Have you listened to it yet? Let us know your favorite part! 🤍 #EXO #KAI #SEHUN #EXOKAISE',
      date: 'December 4',
      likes: 25800,
      hasImage: true,
      avatarUrl: 'assets/images/avatar4.png',
      imageUrl: 'assets/images/kase.png',
    ),
    Post(
      userName: 'LAY',
      content:
          'Music has always been my way of expressing myself. Thank you to everyone who continues to support my journey. Sending love to all my fans! ❤️ #LAY #ZhangYixing',
      date: 'December 4',
      likes: 18700,
      hasImage: true,
      avatarUrl: 'assets/images/avatar5.png',
      imageUrl: 'assets/images/avatar5.png',
    ),
    Post(
      userName: 'BAEKHYUN',
      content:
          'EXO-Ls, I hope you are taking care of yourselves! Thank you for always giving me strength and making every moment on stage unforgettable. I love you! 🐶❤️ #BAEKHYUN',
      date: 'December 3',
      likes: 32100,
      hasImage: true,
      avatarUrl: 'assets/images/avatar6.png',
      imageUrl: 'assets/images/baek.png',
    ),
    Post(
      userName: 'National University',
      content:
          'CHAMPIONSHIP PRIDE! 🏆💛💙 Our NU Pep Squad continues to make the Bulldog community proud with their incredible talent, teamwork, and dedication. Congratulations to our amazing athletes! Once a Bulldog, always a Bulldog! #NationalUniversity #NUPepSquad #GoBulldogs',
      date: 'December 3',
      likes: 12500,
      hasImage: true,
      avatarUrl: 'assets/images/avatar7.png',
      imageUrl: 'assets/images/cdc.png',
    ),
    Post(
      userName: 'Netflix Philippines',
      content:
          'Need a new K-drama to binge-watch? 🍿 Add "Take Charge of My Heart" to your watchlist! If you love romance, unexpected moments, and kilig scenes, this might be your next favorite. Who else loves discovering new K-dramas? ❤️ #NetflixPH #KDramaRecommendations',
      date: 'December 3',
      likes: 8900,
      hasImage: true,
      avatarUrl: 'assets/images/avatar8.png',
      imageUrl: 'assets/images/drama.png',
    ),
    Post(
      userName: 'Pinoy Big Brother',
      content:
          'PBB fans, let’s talk about Jeo! 👀 What do you think about his journey and memorable moments inside the Big Brother house? Is he one of your favorite housemates? Share your thoughts below! ❤️ #PBB #PBBJeo #PBBHousemates',
      date: 'December 2',
      likes: 5600,
      hasImage: true,
      avatarUrl: 'assets/images/avatar9.png',
      imageUrl: 'assets/images/jeo.png',
    ),
    Post(
      userName: 'SM',
      content:
          'HOLIDAY SEASON IS HERE! 🇵🇭🎄 As Christmas gets closer, Filipinos are starting to prepare for family gatherings, shopping, and holiday travels. Remember to plan your trips early, stay safe, and keep an eye on your budget. What are your plans this Christmas? #Philippines #Christmas2026 #SM',
      date: 'December 1',
      likes: 4200,
      hasImage: true,
      avatarUrl: 'assets/images/avatar10.png',
      imageUrl: 'assets/images/xmas.png',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        return NewsFeedCard(
          userName: post.userName,
          postContent: post.content,
          date: post.date,
          numOfLikes: post.likes,
          hasImage: post.hasImage,
          imageUrl: post.imageUrl,
          avatarUrl: post.avatarUrl,
        );
      },
    );
  }
}