import 'package:flutter/material.dart';
import 'package:insta_scrn/instascrn.dart';

class Chatscrn extends StatefulWidget {
  const Chatscrn({super.key});

  @override
  State<Chatscrn> createState() => _ChatscrnState();
}

class _ChatscrnState extends State<Chatscrn> {
  final textCtrl = TextEditingController();
  final List<String> imagePaths = [
    'assets/image1.png',
    'assets/image2.png',
    'assets/image3.png',
    'assets/image4.png',
    'assets/image5.png',
    'assets/a6.jpeg',
    'assets/image7.png',
    'assets/image8.png',
    'assets/image9.png',
    'assets/image10.png',
    'assets/a1.jpeg',
    'assets/c1.jpeg',
    'assets/a8.jpeg',
    'assets/c7.jpeg',
    'assets/a5.jpeg',
    'assets/b1.jpeg',
    'assets/image6.png',
    'assets/b9.jpeg',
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
  ];
  final List<String> nameU = [
    'Krishna✨',
    'Suresh❤️',
    'cherry 🤗',
    'Rohit😎',
    'Prasad❤️‍🩹',
    'Harsha❤️',
    'Akhil✨',
    'Surya💥👑',
    'Shanthi🤗',
    'Sivaaa💝',
  ];
  final List<String> nameM = [
    'Sandeep 🔥',
    'Karthik 😎',
    'Harsha Vardhan',
    'Sravya 💞✨',
    'Ramya Kumari 🩵',
    'Varmaa Babu 💪',
    'Saranya lily 😇💞',
    'Akki 🥰',
    'Rowdy princess 👑',
    'Abdul mubeen 🤘',
    'Sirisha 💫💥',
    '🖤 Bhargavi',
    'Kavya 🩷🩷',
    'Sweety girl 💝',
    'Mohan Kiran',
    '💫Anitha 💥',
    'Angel keerthi 🌹',
    'Nithin Reddy 😎',
  ];
  final List<String> nameA = [
    'Active 7h ago',
    'Mentioned you in a story.',
    'Liked a message.',
    'Thank you 🥰',
    'Replied to your note:🔥🔥',
    'Sent a reel by itz.me.azz...',
    'Sent a message',
    'Sent a reel by uselessvibes..',
    'Sent a post by broken_babu..',
    'Reacted 😂 to your mess...',
    'Seen last week',
    'Sent a reel by chotu_07',
    'Sent a reel by darling01..',
    'Liked a message.',
    'Thank you 🥰',
    'Replied to your note:🩷🩷',
    'Sent a message',
    'Sent a post by sureshkumar..',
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
        title: Row(
          children: [
            Text(
              "_mr._.prasad_",
              style: TextStyle(color: Colors.white, fontSize: 24),
            ),
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.keyboard_arrow_down, color: Colors.white),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.auto_awesome, size: 28, color: Colors.white),
          ),
          SizedBox(width: 4),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.edit_square, size: 28, color: Colors.white),
          ),
          SizedBox(width: 4),
        ],
      ),
      body: Stack(
        children: [
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: TextField(
                  controller: textCtrl,
                  decoration: InputDecoration(
                    prefixIcon: Padding(
                      padding: const EdgeInsets.only(left: 16, right: 8),
                      child: Icon(
                        Icons.circle_outlined,
                        color: Colors.blue,
                        size: 32,
                      ),
                    ),
                    filled: true,
                    fillColor: Color(0xFF2B3036),
                    hintText: "Ask Meta AI or Search",
                    hintStyle: TextStyle(color: Colors.grey),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: SizedBox(
                  height: 180,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.symmetric(vertical: 16),
                    itemBuilder: (context, index) {
                      return Stack(
                        children: [
                          Positioned(
                            bottom: 24,
                            left: 4,
                            child: Column(
                              spacing: 4,
                              children: [
                                Container(
                                  width: 80,
                                  height: 80,
                                  decoration: BoxDecoration(
                                    color: Colors.black,
                                    shape: BoxShape.circle,
                                    image: DecorationImage(
                                      image: AssetImage(imagePaths[index]),
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                ),
                                Text(
                                  nameU[index],
                                  style: TextStyle(color: Colors.white),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            width: 90,
                            height: 50,
                            decoration: BoxDecoration(
                              color: Color(0xFF2B3036),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Center(
                              child: Text(
                                "hello",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                    separatorBuilder: (context, index) {
                      return SizedBox(width: 20);
                    },
                    itemCount: 10,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 8, right: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Messages",
                      style: TextStyle(fontSize: 20, color: Colors.white),
                    ),
                    Text(
                      "Requests",
                      style: TextStyle(
                        fontSize: 20,
                        color: const Color.fromARGB(255, 3, 91, 162),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16),
              Expanded(
                child: ListView.separated(
                  scrollDirection: Axis.vertical,
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(left: 12, right: 12),
                      child: SizedBox(
                        height: 90,
                        child: Row(
                          spacing: 16,
                          children: [
                            Container(
                              height: 60,
                              width: 60,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                image: DecorationImage(
                                  image: AssetImage(imagePaths[index]),
                                ),
                              ),
                            ),
                            Row(
                              // spacing: 72,
                              spacing: 42,
                              children: [
                                SizedBox(
                                  // width: 250,
                                  width: 200,
                                  height: 80,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        nameM[index],
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: Colors.white,
                                        ),
                                      ),
                                      Text(
                                        nameA[index],
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  onPressed: () {},
                                  icon: Icon(
                                    Icons.camera_alt_outlined,
                                    size: 28,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                  separatorBuilder: (context, index) {
                    return SizedBox(height: 4);
                  },
                  itemCount: 18,
                ),
              ),
            ],
          ),
          // Bottombar(),
        ],
      ),
    );
  }
}
