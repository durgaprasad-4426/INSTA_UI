import 'package:flutter/material.dart';
import 'package:insta_scrn/drawer.dart';
import 'package:insta_scrn/instascrn.dart';
import 'package:insta_scrn/posts_view.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  final List<String> name = [
    'Cricket',
    'Myday',
    'Friends',
    'Whishes',
    'Songs',
    'Bikes',
    'Tours',
    'Party',
    'Family',
    'Movies',
  ];

  final List<String> images = [
    'assets/pic1.png',
    'assets/pic2.png',
    'assets/pic3.png',
    'assets/pic4.png',
    'assets/pic5.png',
    'assets/pic6.png',
    'assets/pic7.png',
    'assets/pic8.png',
    'assets/pic9.png',
    'assets/pic10.png',
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Instascrn()),
            );
          },
          icon: Icon(Icons.arrow_back, color: Colors.white, size: 32),
        ),
        title: Text(
          "Profile",
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        actions: [
          EndDrawerButton(
            color: Colors.white,
            style: IconButton.styleFrom(iconSize: 32),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context)=>DrawerN()));
            },
          ),
        ],
        backgroundColor: Colors.black,
      ),
      // endDrawer: Drawer(),
      body: Column(
        spacing: 8,
        children: [
          SizedBox(
            width: double.infinity,
            height: 150,
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Image.asset('assets/image.png'),
                        ),
                      );
                    },
                    child: Container(
                      width: 110,
                      height: 110,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        image: DecorationImage(
                          image: AssetImage('assets/image.png'),
                        ),
                        border: Border.all(color: Color(0xFF2B3036), width: 5),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 8,
                    children: [
                      Text(
                        "Durga Prasad",
                        style: TextStyle(fontSize: 20, color: Colors.white),
                      ),
                      Row(
                        spacing: 28,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "10",
                                style: TextStyle(
                                  fontSize: 20,
                                  color: Colors.white,
                                ),
                              ),
                              Text(
                                "posts",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "20M",
                                style: TextStyle(
                                  fontSize: 20,
                                  color: Colors.white,
                                ),
                              ),
                              Text(
                                "followers",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "100",
                                style: TextStyle(
                                  fontSize: 20,
                                  color: Colors.white,
                                ),
                              ),
                              Text(
                                "following",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Row(
            spacing: 8,
            children: [
              SizedBox(width: 4),
              Container(
                width: 160,
                // width: 175,
                height: 36,
                decoration: BoxDecoration(
                  color: Color(0xFF2B3036),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    "Edit profile",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
              Container(
                width: 160,
                // width: 175,
                height: 36,
                decoration: BoxDecoration(
                  color: Color(0xFF2B3036),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    "Share profile",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: Color(0xFF2B3036),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: IconButton(
                    onPressed: () {},
                    icon: Center(child: Icon(Icons.person_add_outlined, color: Colors.white)),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 4),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              spacing: 12,
              children: [
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 8),
                      child: Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        child: IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.add, color: Colors.white, size: 32),
                        ),
                      ),
                    ),
                    SizedBox(height: 5,),
                    Text("New", style: TextStyle(color: Colors.white)),
                  ],
                ),
                SizedBox(
                  height: 105,
                  child: Expanded(
                    child: ListView.separated(
                      shrinkWrap: true,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        return Column(
                          children: [
                            GestureDetector(
                              onTap: () {
                                Navigator.push(context, MaterialPageRoute(builder: (context)=>Image.asset(images[index])));
                              },
                              child: Container(
                                width: 80,
                                height: 80,
                                decoration: BoxDecoration(
                                  color: Colors.black,
                                  shape: BoxShape.circle,
                                  image: DecorationImage(image: AssetImage(images[index]), fit: BoxFit.fill),
                                  border: Border.all(
                                    color: Color(0xFF2B3036),
                                    width: 3,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 5,),
                            Text(
                              name[index],
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        );
                      },
                      separatorBuilder: (context, index) {
                        return SizedBox(width: 12);
                      },
                      itemCount: 10,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.grid_on),
                color: Color(0xFFf9fbfa),
                iconSize: 32,
              ),
              SizedBox(width: 12),
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.ondemand_video_outlined),
                color: Color(0xFFa4abb3),
                iconSize: 32,
              ),
              SizedBox(width: 12),
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.person_pin_outlined),
                color: Color(0xFFa4abb3),
                iconSize: 32,
              ),
            ],
          ),
          SizedBox(height: 4),
          Expanded(
            child: GridView.count(
              crossAxisCount: 3,
              crossAxisSpacing: 2,
              mainAxisSpacing: 2,
              childAspectRatio: 0.7,
              children: List.generate(
                imagePaths.length,
                (index) => GestureDetector(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>Image.asset(imagePaths[index])));
                  },
                  child: PostsView(imagePath: imagePaths[index])),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
