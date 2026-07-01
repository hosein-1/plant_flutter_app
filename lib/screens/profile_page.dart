import 'package:flutter/material.dart';
import 'package:plant_app/const/constants.dart';
import 'package:plant_app/widgets/profile_widget.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ScanPageState();
}

class _ScanPageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.all(20.0),
        height: size.height,
        width: size.width,
        child: Column(
          //profile image
          children: <Widget>[
            Container(
              width: 150.0,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Constants.primaryColor.withValues(alpha: 0.5),
                  width: 5.0,
                ),
              ),
              child: const CircleAvatar(
                radius: 60.0,
                backgroundColor: Colors.transparent,
                backgroundImage: ExactAssetImage('assets/images/profile.jpg'),
              ),
            ),
            const SizedBox(height: 20.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                Text(
                  'ساناز امینی',
                  style: TextStyle(
                    color: Constants.blackColor,
                    fontSize: 20.0,
                    fontFamily: 'BYekan',
                  ),
                ),
                const SizedBox(width: 5.0),
                SizedBox(
                  height: 20.0,
                  child: Image.asset('assets/images/verified.png'),
                ),
              ],
            ),
            const SizedBox(height: 10.0),
            Text(
              'sanaz@gmail.com',
              style: TextStyle(
                color: Constants.blackColor.withValues(alpha: 0.4),
                fontSize: 16.0,
              ),
            ),
            const SizedBox(height: 30.0),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                BuildOptions(title: 'پروفایل من', icon: Icons.person),
                BuildOptions(title: 'تنظیمات', icon: Icons.settings),
                BuildOptions(
                  title: 'اطلاع رسانی‌ها',
                  icon: Icons.notifications,
                ),
                BuildOptions(title: 'شبکه‌های اجتماعی', icon: Icons.share),
                BuildOptions(title: 'خروج', icon: Icons.logout),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
