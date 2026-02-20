import 'package:flutter/material.dart';

class Reels extends StatefulWidget {
  const Reels({super.key});

  @override
  State<Reels> createState() => _ReelsState();
}

class _ReelsState extends State<Reels> {
  final List<String> profile = [
    'alwaysInsta_yt',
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
    'mr._ajay',
    'shyam_kumar_',
    'someone_killer',
    'itz_me_chinu_._',
    'chandu__man._',
    '_friends_call_sai',
    'kalyan_roy',
    'crime._.partners',
    '_ms._attitude_.',
  ];
  final List<String> subprofile = [];
  final List<String> tagline = [
    'Tag that Friend 😎😂🤣',
    'Be addicted to 🏋️ ..',
    '❤️❤️❤️ ............',
    'Her in traditional 🫣🤗',
    'Dont just pass like seasons...',
    'maybe someone will relate 💓..',
    '`` Peace ☮️☮️ ``',
    'Someone is suffering from both!',
    'Comment for this .....',
    'Literally mee 😎😎',
    'Yepudu meet Avudham raa !!',
    'Mention 💗💗',
    '# Cricket 🏏🏏...',
    'Follow for more amazing content💫',
    'Manam em special em kadhu ekada!..',
    'Finally I accept that one ✨💞',
    'That one friend 🫂❤️‍🩹',
    'Silence is better ........',
    'see moree',
    'Those lines 🤯🤯......',
    '💫 Save and Share it.. ...',
    'Time to rebuild...',
    'Follow and support❤️',
    'Em chesina vadaladu gah!!..',
    'Correct a kadha?',
    'Lost Interest in ❤️...',
    'Challenge accepted..😎',
    'First Priority 💞💞. .. ...',
    'Tag that pulihora friend🫂❤️‍🩹',
    'Everything happens for a reason💯',
  ];
  final List<String> liked = [];
  final List<String> images = [
    'assets/image4.png',
    'assets/image5.png',
    'assets/image6.png',
    'assets/a3.jpeg',
    'assets/a4.jpeg',
    'assets/a5.jpeg',
    'assets/b7.jpeg',
    'assets/b8.jpeg',
    'assets/b9.jpeg',
    'assets/c4.jpeg',
    'assets/c5.jpeg',
    'assets/c6.jpeg',
    'assets/pic1.png',
    'assets/pic2.png',
    'assets/pic3.png',
    'assets/image1.png',
    'assets/image2.png',
    'assets/image3.png',
    'assets/a7.jpeg',
    'assets/a8.jpeg',
    'assets/a9.jpeg',
    'assets/b1.jpeg',
    'assets/b2.jpeg',
    'assets/b3.jpeg',
    'assets/pic5.png',
    'assets/pic6.png',
    'assets/pic7.png',
    'assets/c1.jpeg',
    'assets/c2.jpeg',
    'assets/c8.jpeg',
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: PageView.builder(
        scrollDirection: Axis.vertical,
        itemCount: 30,
        itemBuilder: (context, index) {
          return Container(
            decoration: BoxDecoration(),
            child: Stack(
              children: [
                Image.asset(
                  'assets/img.png',
                  fit: BoxFit.fill,
                  width: double.infinity,
                  height: double.infinity,
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 300),
                            child: SizedBox(
                              width: 310,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                spacing: 8,
                                children: [
                                  Row(
                                    spacing: 12,
                                    children: [
                                      Container(
                                        width: 60,
                                        height: 60,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          image: DecorationImage(
                                            image: AssetImage(images[index]),
                                            fit: BoxFit.fill,
                                          ),
                                          border: Border.all(
                                            color: Colors.red,
                                            width: 2,
                                          ),
                                        ),
                                      ),
                                      Column(
                                        spacing: 4,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            profile[index],
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Container(
                                        width: 100,
                                        height: 44,
                                        decoration: BoxDecoration(
                                          color: Colors.transparent,
                                          borderRadius: BorderRadius.circular(16),
                                          border: Border.all(
                                            color: Colors.white,
                                            width: 1.5,
                                          ),
                                        ),
                                        child: Center(
                                          child: Text(
                                            "Follow",
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 16,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    tagline[index],
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          // SizedBox(width: 50),
                          SizedBox(width: 10),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 30),
                            child: Column(
                              spacing: 20,
                              children: [
                                colM(Icons.favorite_border_outlined, "20.1k"),
                                colM(Icons.comment_outlined, "196"),
                                colM(Icons.send_outlined, "24k"),
                                IconButton(
                                  onPressed: () {},
                                  icon: Icon(Icons.more_vert_outlined),
                                  iconSize: 32,
                                  color: Colors.white,
                                ),
                                Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 3,
                                    ),
                                    image: DecorationImage(
                                      image: AssetImage('assets/download.png'),
                                    ),
                                  ),
                                  child: Icon(
                                    Icons.audiotrack,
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
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget colM(IconData icn, String txt) {
    return Column(
      children: [
        IconButton(
          onPressed: () {},
          icon: Icon(icn),
          iconSize: 36,
          color: Colors.white,
        ),
        Text(txt, style: TextStyle(color: Colors.white, fontSize: 16)),
      ],
    );
  }
}
