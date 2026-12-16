import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

class PostCard extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String? imageUrl;
  final String? avatarUrl;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.hasImage = false,
    this.imageUrl,
    this.avatarUrl,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  late int _likesCount;
  bool _isLiked = false;

  @override
  void initState() {
    super.initState();
    _likesCount = widget.numOfLikes;
  }

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
      _likesCount += _isLiked ? 1 : -1;
    });
  }

    Widget _buildAvatar({double radius = 18}) {
    final path = widget.avatarUrl;
    final hasAvatar = path != null && path.isNotEmpty;
    ImageProvider? provider;
    if (hasAvatar) {
      provider = path.startsWith('http')
          ? NetworkImage(path) as ImageProvider
          : AssetImage(path);
    }
    return CircleAvatar(
      radius: radius.r,
      backgroundColor: appLightPrimary.withValues(alpha: 0.25),
      backgroundImage: provider,
      child: !hasAvatar
          ? Icon(
              Icons.person,
              size: (radius * 1.1).sp,
              color: appDarkPrimary,
            )
          : null,
    );
  }

  Widget _buildPostImage() {
    if (!widget.hasImage) {
      return SizedBox(height: 1.h);
    }

    final path = widget.imageUrl;
    if (path != null && path.isNotEmpty) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(6.r),
        child: !path.startsWith('http')
            ? Image.asset(
                path,
                width: double.infinity,
                height: 220.h,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 220.h,
                    color: Colors.grey[200],
                    alignment: Alignment.center,
                    child: const Icon(Icons.broken_image,
                        size: 40, color: Colors.grey),
                  );
                },
              )
            : Image.network(
                path,
                width: double.infinity,
                height: 220.h,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 220.h,
                    color: Colors.grey[200],
                    alignment: Alignment.center,
                    child: const Icon(Icons.broken_image,
                        size: 40, color: Colors.grey),
                  );
                },
              ),
      );
    }

    // Fallback placeholder if hasImage is true without a URL
    return SizedBox(
      height: 200.h,
      width: double.infinity,
      child: const Placeholder(),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
    Color? activeColor,
  }) {
    final color = activeColor ?? appDarkPrimary;
    return TextButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, color: color, size: 18.sp),
      label: CustomText(
        text: label,
        fontSize: 12.sp,
        color: color,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final activeLikeColor = _isLiked ? appPrimary : appDarkPrimary;

    return Card(
      margin: EdgeInsets.all(10.sp),
      child: Padding(
        padding: EdgeInsets.all(10.sp),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header: Avatar, Name, Date, Privacy Icon, More
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                _buildAvatar(radius: 18),
                SizedBox(width: 10.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: widget.userName,
                      fontSize: 15.sp,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CustomText(
                          text: widget.date,
                          fontSize: 12.sp,
                          color: Colors.grey,
                        ),
                        SizedBox(width: 3.w),
                        Icon(
                          Icons.public,
                          color: Colors.grey,
                          size: 15.sp,
                        ),
                      ],
                    ),
                  ],
                ),
                const Spacer(),
                const Icon(Icons.more_horiz),
              ],
            ),
            SizedBox(height: 8.h),

            // Post Content
            CustomText(
              text: widget.postContent,
              fontSize: 12.sp,
              color: Colors.black,
            ),
            SizedBox(height: 8.h),

            // Dynamic Post Image
            _buildPostImage(),
            SizedBox(height: 8.h),

            // Like, Comment, Share Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildActionButton(
                  icon: _isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                  label: _likesCount.toString(),
                  onPressed: _toggleLike,
                  activeColor: activeLikeColor,
                ),
                _buildActionButton(
                  icon: Icons.comment_outlined,
                  label: 'Comment',
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Comment tapped')),
                    );
                  },
                ),
                _buildActionButton(
                  icon: Icons.redo,
                  label: 'Share',
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Share tapped')),
                    );
                  },
                ),
              ],
            ),
            Divider(height: 12.h, color: Colors.grey[300]),

            // Comment Input Box with User Avatar
            Row(
              children: [
                _buildAvatar(radius: 14),
                SizedBox(width: 10.w),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(15.r),
                    ),
                    child: CustomText(
                      text: 'Write a comment...',
                      fontSize: 11.sp,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10.h),

            // View Comments
            CustomText(
              text: 'View comments',
              fontSize: 12.sp,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ],
        ),
      ),
    );
  }
}