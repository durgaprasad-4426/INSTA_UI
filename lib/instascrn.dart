import 'package:flutter/material.dart';
import 'package:insta_scrn/add_details.dart';
import 'package:insta_scrn/bottombar.dart';
import 'package:insta_scrn/profile.dart';

class Instascrn extends StatefulWidget {
  const Instascrn({super.key});

  @override
  State<Instascrn> createState() => _InstascrnState();
}

class _InstascrnState extends State<Instascrn> {
  final List<String> imagePaths = [
    'assets/image1.png',
    'assets/image2.png',
    'assets/image3.png',
    'assets/image4.png',
    'assets/image5.png',
    'assets/image6.png',
    'assets/image7.png',
    'assets/image8.png',
    'assets/image9.png',
    'assets/image10.png',
    'assets/a3.jpeg',
    'assets/a4.jpeg',
    'assets/a5.jpeg',
    'assets/a6.jpeg',
    'assets/b7.jpeg',
    'assets/b8.jpeg',
    'assets/b9.jpeg',
    'assets/c1.jpeg',
    'assets/c4.jpeg',
    'assets/c5.jpeg',
  ];
  final List<String> names = [
    'prasad_07',
    '_siva_01',
    'vamsi.23',
    'ram._69',
    'vijay_.12 ',
    'krishna78',
    '_ajay_.95',
    'chinnu_1',
    'cherry_02',
    'lucky._.143',
    '_kavya._.98',
    '_ms_sweety._11',
    'attitude__boy_',
    'mr_ram__987',
    'veeru__bai',
    '_.mr._babu__',
    'king._raju._',
    'ms__.beautiful_',
    'angel_priya_143',
    '_rowdy._.girl__',
  ];
  final List<int> nums = [
    315,
    269,
    251,
    301,
    245,
    209,
    312,
    364,
    291,
    220,
    451,
    100,
    254,
    361,
    485,
    416,
    258,
    189,
    312,
    256,
  ];
  final List<int> nums1 = [
    15,
    26,
    19,
    31,
    25,
    35,
    12,
    34,
    21,
    22,
    45,
    10,
    25,
    36,
    85,
    46,
    58,
    89,
    12,
    56,
  ];
  bool _isV = false;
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
              MaterialPageRoute(builder: (context) => AddDetails()),
            );
          },
          icon: Icon(Icons.add_box_outlined, color: Colors.white, size: 32),
        ),
        title: Text(
          "Instagram",
          style: TextStyle(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.all(4),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Profile()),
                );
              },
              child: ClipRRect(
                borderRadius: BorderRadius.circular(32),
                child: Image.asset('assets/image.png', fit: BoxFit.fill),
              ),
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          Column(
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  spacing: 20,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Stack(
                          children: [
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder:
                                        (context) =>
                                            Image.asset('assets/image.png'),
                                  ),
                                );
                              },
                              child: Container(
                                width: 84,
                                height: 84,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                  image: DecorationImage(
                                    image: AssetImage('assets/image.png'),
                                    fit: BoxFit.fill,
                                  ),
                                  border: Border.all(
                                    color: Color(0xFF2B3036),
                                    width: 5,
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              bottom: 1,
                              right: 1,
                              child: GestureDetector(
                                onTap: () {},
                                child: Container(
                                  width: 30,
                                  height: 30,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.black,
                                      width: 2,
                                    ),
                                  ),
                                  child: Icon(Icons.add),
                                ),
                              ),
                            ),
                          ],
                        ),
                        Text(
                          "Your story",
                          style: TextStyle(color: Colors.white),
                        ),
                        SizedBox(height: 8),
                      ],
                    ),
                    SizedBox(
                      height: 140,
                      child: Expanded(
                        child: ListView.separated(
                          shrinkWrap: true,
                          scrollDirection: Axis.horizontal,
                          padding: EdgeInsets.symmetric(vertical: 16),
                          itemBuilder: (context, index) {
                            return Column(
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder:
                                            (context) =>
                                                Image.asset(imagePaths[index]),
                                      ),
                                    );
                                  },
                                  child: Container(
                                    width: 80,
                                    height: 80,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      shape: BoxShape.circle,
                                      image: DecorationImage(
                                        image: AssetImage(imagePaths[index]),
                                        fit: BoxFit.fill,
                                      ),
                                      border: Border.all(
                                        color: const Color.fromARGB(
                                          255,
                                          255,
                                          75,
                                          135,
                                        ),
                                        width: 2.5,
                                      ),
                                    ),
                                  ),
                                ),
                                Text(
                                  names[index],
                                  style: TextStyle(color: Colors.white),
                                ),
                              ],
                            );
                          },
                          separatorBuilder: (context, index) {
                            return SizedBox(width: 20);
                          },
                          itemCount: imagePaths.length,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 12),
              Expanded(
                child: ListView.separated(
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
                    return SizedBox(
                      height: 500,
                      width: double.infinity,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ListTile(
                            leading: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder:
                                        (context) =>
                                            Image.asset(imagePaths[index]),
                                  ),
                                );
                              },
                              child: Container(
                                height: 60,
                                width: 60,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.purple,
                                  image: DecorationImage(
                                    image: AssetImage(imagePaths[index]),
                                  ),
                                ),
                              ),
                            ),
                            title: Container(
                              width: double.infinity,
                              height: 50,
                              decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(28),
                                border: Border.all(
                                  width: 1.2,
                                  // color: const Color.fromARGB(255, 72, 71, 71),
                                  color: Colors.white,
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.only(left: 24),
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    names[index],
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                              ),
                            ),
                            trailing: IconButton(
                              onPressed: () {},
                              icon: Icon(
                                Icons.more_vert_sharp,
                                size: 40,
                                // color: const Color.fromARGB(255, 187, 184, 184),
                                color: Colors.white,
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context)=>Image.asset(imagePaths[index])));
                            },
                            child: Container(
                              height: 330,
                              width: double.infinity,
                              margin: EdgeInsets.only(
                                top: 16,
                                bottom: 16,
                                left: 32,
                                right: 32,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(24),
                                image: DecorationImage(
                                  image: AssetImage(imagePaths[index]),
                                  fit: BoxFit.fill,
                                ),
                              ),
                            ),
                          ),
                          Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(left: 24),
                                child: Row(
                                  children: [
                                    IconButton(
                                      onPressed: () {},
                                      icon: Icon(
                                        Icons.chat_bubble_outline,
                                        size: 28,
                                        // color: const Color.fromARGB(
                                        //   255,
                                        //   187,
                                        //   184,
                                        //   184,
                                        // ),
                                        color: Colors.white,
                                      ),
                                    ),
                                    IconButton(
                                      onPressed: () {
                                        setState(() {
                                          _isV = !_isV;
                                        });
                                      },
                                      icon: Icon(
                                        _isV
                                            ? Icons.favorite
                                            : Icons.favorite_border_outlined,
                                        size: 28,
                                        // color: const Color.fromARGB(
                                        //   255,
                                        //   187,
                                        //   184,
                                        //   184,
                                        // ),
                                        color: Colors.white,
                                      ),
                                    ),
                                    IconButton(
                                      onPressed: () {},
                                      icon: Icon(
                                        Icons.send_outlined,
                                        size: 28,
                                        // color: const Color.fromARGB(
                                        //   255,
                                        //   187,
                                        //   184,
                                        //   184,
                                        // ),
                                        color: Colors.white,
                                      ),
                                    ),
                                    SizedBox(width: 160),
                                    IconButton(
                                      onPressed: () {},
                                      icon: Icon(
                                        Icons.save_outlined,
                                        size: 28,
                                        // color: const Color.fromARGB(
                                        //   255,
                                        //   187,
                                        //   184,
                                        //   184,
                                        // ),
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 32),
                                child: Row(
                                  children: [
                                    Text(
                                      "${nums[index]} Likes",
                                      style: TextStyle(
                                        // color: const Color.fromARGB(
                                        //   255,
                                        //   187,
                                        //   184,
                                        //   184,
                                        // ),
                                        color: Colors.white,
                                      ),
                                    ),
                                    SizedBox(width: 160),
                                    Text(
                                      "${nums1[index]} minutes ago",
                                      style: TextStyle(
                                        // color: const Color.fromARGB(
                                        //   255,
                                        //   187,
                                        //   184,
                                        //   184,
                                        // ),
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                  separatorBuilder: (context, index) {
                    return SizedBox(height: 12);
                  },
                  itemCount: imagePaths.length,
                ),
              ),
            ],
          ),
          Bottombar(),
        ],
      ),
    );
  }
}
