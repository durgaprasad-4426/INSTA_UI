import 'package:flutter/material.dart';
import 'package:insta_scrn/chatscrn.dart';
import 'package:insta_scrn/instascrn.dart';
import 'package:insta_scrn/notifications.dart';
import 'package:insta_scrn/reels.dart';
import 'package:insta_scrn/search.dart';

class Bottombar extends StatelessWidget {
  const Bottombar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 670),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          conS(context,Icons.search),
          conR(context,Icons.ondemand_video_outlined),
          conH(context,Icons.home),
          conN(context,Icons.favorite_outline),
          conM(context,Icons.chat_outlined),
        ],
      ),
    );
  }
}

Widget conN( BuildContext context,IconData icn) {
  return Container(
    width: 60,
    height: 60,
    decoration: BoxDecoration(
      color: Colors.black,
      shape: BoxShape.circle,
      border: Border.all(color: Colors.white, width: 0.5),
    ),
    child: IconButton(
      onPressed: () {
        Navigator.push(context, MaterialPageRoute(builder: (context)=>Notifications()));
      },
      icon: Icon(icn, size: 32, color: Colors.white),
    ),
  );
}

Widget conR(BuildContext context,IconData icn) {
  return Container(
    width: 60,
    height: 60,
    decoration: BoxDecoration(
      color: Colors.black,
      shape: BoxShape.circle,
      border: Border.all(color: Colors.white, width: 0.5),
    ),
    child: IconButton(
      onPressed: () {
        Navigator.push(context, MaterialPageRoute(builder: (context)=>Reels()));
      },
      icon: Icon(icn, size: 32, color: Colors.white),
    ),
  );
}

Widget conS(BuildContext context,IconData icn) {
  return Container(
    width: 60,
    height: 60,
    decoration: BoxDecoration(
      color: Colors.black,
      shape: BoxShape.circle,
      border: Border.all(color: Colors.white, width: 0.5),
    ),
    child: IconButton(
      onPressed: () {
        Navigator.push(context, MaterialPageRoute(builder: (context)=>Search()));
      },
      icon: Icon(icn, size: 32, color: Colors.white),
    ),
  );
}

Widget conH(BuildContext context, IconData icn) {
  return Container(
    width: 60,
    height: 60,
    decoration: BoxDecoration(
      color: Colors.black,
      shape: BoxShape.circle,
      border: Border.all(color: Colors.blue, width: 1.5),
    ),
    child: IconButton(
      icon: Icon(icn, size: 32, color: Colors.white),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => Instascrn()),
        );
      },
    ),
  );
}
Widget conM(BuildContext context, IconData icn) {
  return Stack(
    children: [
      Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          color: Colors.black,
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: 0.5),
        ),
        child: IconButton(
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context)=>Chatscrn()));
          },
          icon: Icon(icn, size: 32, color: Colors.white),
        ),
      ),
      Positioned(
        top: 5,
        right: 5,
        child: Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(color: Colors.red, shape: BoxShape.circle),
          child: Center(
            child: Text("5", style: TextStyle(color: Colors.white)),
          ),
        ),
      ),
    ],
  );
}