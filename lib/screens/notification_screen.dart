import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/custom_info.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  static const List<
      ({String name, String post, String description, String imageUrl})
  > _notifications = [
    (
      name: 'Ella Cruz',
      post: 'Sunset at the NU campus',
      description: 'liked your post',
      imageUrl: 'assets/images/avatar1.png',
    ),
    (
      name: 'Mark Reyes',
      post: 'Study group tonight',
      description: 'commented: "Count me in!"',
      imageUrl: '',
    ),
    (
      name: 'Mika Tan',
      post: 'Flutter tips',
      description: 'shared your post',
      imageUrl: 'https://picsum.photos/id/102/100/100',
    ),
    (
      name: 'Paolo Lim',
      post: 'Coffee run',
      description: 'liked your post',
      imageUrl: 'assets/images/avatar5.png',
    ),
    (
      name: 'Trisha Gomez',
      post: 'Midterm week',
      description: 'commented: "Same here!"',
      imageUrl: 'assets/images/avatar6.png',
    ),
    (
      name: 'Carlo Ramos',
      post: 'Hackathon team',
      description: 'tagged you in a photo',
      imageUrl: '',
    ),
    (
      name: 'Bianca Uy',
      post: 'Mobile Programming notes',
      description: 'mentioned you in a comment',
      imageUrl: 'https://picsum.photos/id/106/100/100',
    ),
    (
      name: 'John Dela Cruz',
      post: 'Weekend plans',
      description: 'liked your post',
      imageUrl: 'assets/images/avatar9.png',
    ),
    (
      name: 'Nina Aquino',
      post: 'Group projects',
      description: 'shared your post',
      imageUrl: 'assets/images/avatar10.png',
    ),
    (
      name: 'Ella Cruz',
      post: 'Lab Activity 2',
      description: 'commented: "Done na ba?"',
      imageUrl: '',
    ),
    (
      name: 'Mark Reyes',
      post: 'Library session',
      description: 'invited you to an event',
      imageUrl: 'https://picsum.photos/id/110/100/100',
    ),
    (
      name: 'Mika Tan',
      post: 'Flutter tips',
      description: 'liked your comment',
      imageUrl: 'assets/images/avatar4.png',
    ),
    (
      name: 'Paolo Lim',
      post: 'Early class',
      description: 'commented: "Kaya natin to!"',
      imageUrl: 'assets/images/avatar5.png',
    ),
    (
      name: 'Trisha Gomez',
      post: 'Midterm reviewer',
      description: 'sent you a file',
      imageUrl: '',
    ),
    (
      name: 'Carlo Ramos',
      post: 'Hackathon team',
      description: 'invited you to join',
      imageUrl: 'https://picsum.photos/id/114/100/100',
    ),
    (
      name: 'Bianca Uy',
      post: 'Notes request',
      description: 'thanked you for the notes',
      imageUrl: 'assets/images/avatar8.png',
    ),
    (
      name: 'John Dela Cruz',
      post: 'Campus photos',
      description: 'liked your photo',
      imageUrl: 'assets/images/avatar9.png',
    ),
    (
      name: 'Nina Aquino',
      post: 'Throwback post',
      description: 'tagged you in a post',
      imageUrl: '',
    ),
    (
      name: 'Mika Tan',
      post: 'Lab Activity 2',
      description: 'shared your post',
      imageUrl: 'https://picsum.photos/id/118/100/100',
    ),
    (
      name: 'Mark Reyes',
      post: 'Finals schedule',
      description: 'sent you a friend request',
      imageUrl: 'assets/images/avatar2.png',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: _notifications.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final n = _notifications[index];
          return CustomInformation(
            name: n.name,
            post: n.post,
            description: n.description,
            imageUrl: n.imageUrl,
          );
        },
      ),
    );
  }
}
