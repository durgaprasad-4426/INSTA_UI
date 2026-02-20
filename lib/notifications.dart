import 'package:flutter/material.dart';
import 'package:insta_scrn/instascrn.dart';

class Notifications extends StatefulWidget {
  const Notifications({super.key});

  @override
  State<Notifications> createState() => _NotificationsState();
}

class _NotificationsState extends State<Notifications> {
  List<String> img = [
    'assets/b9.jpeg',
    'assets/c4.jpeg',
    'assets/a6.jpeg',
    'assets/a5.jpeg',
    'assets/a9.jpeg',
    'assets/a1.jpeg',
    'assets/b1.jpeg',
    'assets/c2.jpeg',
    'assets/b8.jpeg',
    'assets/b4.jpeg',
    'assets/c8.jpeg',
  ];
  List<String> names = [
    'master',
    'naugty_',
    'sai',
    'Vinay_1',
    'bijjam',
    '_gifts',
    'crazey',
    '_233_girl',
    'master',
    'ramya_01',
    '_Dp',
  ];
  List<String> sname = [
    'liked your story. 1d',
    'liked your story. 1d',
    'liked your story. 1d',
    'liked your story. 1d',
    'liked your story. 1d',
    'liked your story. 1d',
    'liked your story. 1d',
    'liked your story. 1d',
    'liked your story. 1d',
    'liked your story. 1d',
    'liked your story. 1d',
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Instascrn()),
            );
          },
          icon: Icon(Icons.arrow_back, size: 32, color: Colors.white),
        ),
        title: Text(
          'Notifications',
          style: TextStyle(color: Colors.white, fontSize: 24),
        ),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          spacing: 10,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 16.0, left: 12),
              child: Row(
                children: [
                  Icon(Icons.person_add_outlined, color: Colors.white),
                  Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 1.0, right: 28),
                        child: Text(
                          'Follow requests',
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 34.0),
                        child: Text(
                          'Approve or ignore requests',
                          style: TextStyle(color: Colors.white38, fontSize: 14),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.only(right: 288.0),
              child: Text(
                'Last  7  days',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 12),
            SizedBox(
              height: 700,
              child: ListView.builder(
                itemCount: img.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 8.0,
                      horizontal: 12.0,
                    ),
                    child: Row(
                      children: [
                        Stack(
                          children: [
                            Container(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(50),
                                image: DecorationImage(
                                  image: AssetImage(img[index]),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                top: 30.0,
                                left: 30,
                              ),
                              child: Icon(Icons.favorite, color: Colors.red),
                            ),
                          ],
                        ),
                        SizedBox(width: 16),
                        Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                left: 3.0,
                                right: 60,
                              ),
                              child: Text(
                                names[index],
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 10.0),
                              child: Text(
                                sname[index],
                                style: TextStyle(
                                  color: Colors.white38,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 98),
                          child: SizedBox(
                            width: 60,
                            height: 60,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: Image.asset(
                                'assets/story.jpeg',
                                width: 60,
                                height: 60,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
