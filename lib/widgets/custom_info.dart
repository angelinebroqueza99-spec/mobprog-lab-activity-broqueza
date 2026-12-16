import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'custom_text.dart';

/// Reusable info row. Used for notifications and for the Profile "About" tab.
/// Leading visual priority: [icon] -> [imageUrl] (asset or network) -> person icon.
class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl = '',
    this.icon,
    this.postPrefix = 'Posted: ',
    this.showMenu = true,
  });

  final String name;
  final String post;
  final String description;
  final String imageUrl; // asset path or http(s) URL; empty = fallback icon
  final Widget? icon;
  final String postPrefix;
  final bool showMenu;

  Widget _fallback() => Icon(Icons.person, size: 50.sp);

  Widget _leading() {
    if (icon != null) return icon!;
    if (imageUrl.isEmpty) return _fallback();

    final size = 50.sp;
    final image = imageUrl.startsWith('http')
        ? Image.network(
            imageUrl,
            width: size,
            height: size,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => _fallback(),
          )
        : Image.asset(
            imageUrl,
            width: size,
            height: size,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => _fallback(),
          );
    return ClipOval(child: image);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15.sp),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _leading(),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: 20.sp,
                  color: Colors.black,
                  fontWeight: FontWeight.w800,
                ),
                CustomText(
                  text: '$postPrefix$post',
                  fontSize: 13.sp,
                  color: Colors.black,
                ),
                CustomText(
                  text: description,
                  fontSize: 12.sp,
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                ),
              ],
            ),
          ),
          if (showMenu) const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}
