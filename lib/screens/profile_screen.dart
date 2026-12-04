import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/custom_text.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  // Change these to your own details
  static const String _name = 'Angeline Broqueza';
  static const String _bio = 'BSIT Student at National University';
  static const String _avatar = 'assets/images/avatar1.png';
  static const String _cover = 'assets/images/campus.png';

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // Cover photo + profile picture
          Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.bottomCenter,
            children: [
              Image.asset(
                _cover,
                width: double.infinity,
                height: 160.h,
                fit: BoxFit.cover,
              ),
              Positioned(
                bottom: -50.h,
                child: CircleAvatar(
                  radius: 55.r,
                  backgroundColor: Colors.white,
                  child: CircleAvatar(
                    radius: 50.r,
                    backgroundImage: const AssetImage(_avatar),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 60.h),

          CustomText(
            text: _name,
            fontSize: 22.sp,
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
          SizedBox(height: 4.h),
          CustomText(
            text: _bio,
            fontSize: 13.sp,
            color: Colors.grey,
          ),
          SizedBox(height: 16.h),

          // Edit profile button
          ElevatedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Edit profile tapped')),
              );
            },
            icon: const Icon(Icons.edit, size: 18),
            label: const Text('Edit Profile'),
            style: ElevatedButton.styleFrom(
              backgroundColor: appPrimary,
              foregroundColor: Colors.white,
            ),
          ),
          SizedBox(height: 20.h),
          const Divider(),

          // Info rows
          const ListTile(
            leading: Icon(Icons.school, color: appPrimary),
            title: Text('Studies at National University'),
          ),
          const ListTile(
            leading: Icon(Icons.location_on, color: appPrimary),
            title: Text('Manila, Philippines'),
          ),
          const ListTile(
            leading: Icon(Icons.cake, color: appPrimary),
            title: Text('Joined December 2016'),
          ),
        ],
      ),
    );
  }
}