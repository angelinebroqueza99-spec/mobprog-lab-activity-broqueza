import '../widgets/notification.dart' as notif;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  // 20 notifications: who, what they did, and a short description.
    static const List<({String name, String post, String description})>
      _notifications = [
    (name: 'Ella Cruz', post: 'Sunset at the NU campus', description: 'liked your post'),
    (name: 'Mark Reyes', post: 'Study group tonight', description: 'commented: "Count me in!"'),
    (name: 'Mika Tan', post: 'Flutter tips', description: 'shared your post'),
    (name: 'Paolo Lim', post: 'Coffee run', description: 'liked your post'),
    (name: 'Trisha Gomez', post: 'Midterm week', description: 'commented: "Same here!"'),
    (name: 'Carlo Ramos', post: 'Hackathon team', description: 'tagged you in a photo'),
    (name: 'Bianca Uy', post: 'Mobile Programming notes', description: 'mentioned you in a comment'),
    (name: 'John Dela Cruz', post: 'Weekend plans', description: 'liked your post'),
    (name: 'Nina Aquino', post: 'Group projects', description: 'shared your post'),
    (name: 'Ella Cruz', post: 'Lab Activity 2', description: 'commented: "Done na ba?"'),
    (name: 'Mark Reyes', post: 'Library session', description: 'invited you to an event'),
    (name: 'Mika Tan', post: 'Flutter tips', description: 'liked your comment'),
    (name: 'Paolo Lim', post: 'Early class', description: 'commented: "Kaya natin to!"'),
    (name: 'Trisha Gomez', post: 'Midterm reviewer', description: 'sent you a file'),
    (name: 'Carlo Ramos', post: 'Hackathon team', description: 'invited you to join'),
    (name: 'Bianca Uy', post: 'Notes request', description: 'thanked you for the notes'),
    (name: 'John Dela Cruz', post: 'Campus photos', description: 'liked your photo'),
    (name: 'Nina Aquino', post: 'Throwback post', description: 'tagged you in a post'),
    (name: 'Mika Tan', post: 'Lab Activity 2', description: 'shared your post'),
    (name: 'Mark Reyes', post: 'Finals schedule', description: 'sent you a friend request'),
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
          return notif.Notification(
            name: n.name,
            post: n.post,
            description: n.description,
          );
        },
      ),
    );
  }
}
