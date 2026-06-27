import 'package:flutter/material.dart';
import 'package:mainproject/feature/home/home.dart';
import 'package:mainproject/feature/setting/settingscreen.dart';

class drawer extends StatelessWidget {
  const drawer({super.key});

  @override
  Widget build(BuildContext context) {
    return  Drawer(
      backgroundColor: Color(0xff2D4A3E),
        child: ListView(
          children: [
            ListTile(
              title: Text('home'),
              onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) =>Home()),
      
            );},
            ),
            ListTile(
              title: Text('profile'),
              onTap: () {},
            ),
            ListTile(
              title: Text('notifications'),
              onTap: () {},
            ),
            ListTile(
              title: Text('states'),
              onTap: () {},
            ),ListTile(
              title: Text('schedual'),
              onTap: () {},
            ),
            ListTile(
              title: Text('settings'),
              onTap: () {
                
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) =>SettingScreen()),
      
            );
              },
            ),

          ],
        ),
      );
  }
}