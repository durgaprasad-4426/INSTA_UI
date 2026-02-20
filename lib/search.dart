import 'package:flutter/material.dart';

class Search extends StatefulWidget {
  const Search({super.key});

  @override
  State<Search> createState() => _SearchState();
}

class _SearchState extends State<Search> {
  final List<String> searchI = [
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
    'assets/a1.jpeg',
    'assets/a2.jpeg',
    'assets/a3.jpeg',
    'assets/a4.jpeg',
    'assets/a5.jpeg',
    'assets/a6.jpeg',
    'assets/a7.jpeg',
    'assets/a8.jpeg',
    'assets/a9.jpeg',
    'assets/b1.jpeg',
    'assets/b2.jpeg',
    'assets/b3.jpeg',
    'assets/b4.jpeg',
    'assets/b6.jpeg',
    'assets/b7.jpeg',
    'assets/b8.jpeg',
    'assets/b9.jpeg',
    'assets/c1.jpeg',
    'assets/c2.jpeg',
    'assets/c3.jpeg',
    'assets/c4.jpeg',
    'assets/c5.jpeg',
    'assets/c6.jpeg',
    'assets/c7.jpeg',
    'assets/c8.jpeg',
    'assets/img.png',
    'assets/pic1.png',
    'assets/pic2.png',
    'assets/pic3.png',
    'assets/pic4.png',
    'assets/pic5.png',
    'assets/pic6.png',
    'assets/pic7.png',
    'assets/pic8.png',
    'assets/pic9.png',
    'assets/c3.jpeg',
    'assets/b1.jpeg',
    'assets/pic6.png',
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 36, left: 16, right: 16),
            child: TextField(
              decoration: InputDecoration(
                prefixIcon: Icon(
                  Icons.search_outlined,
                  color: Colors.white,
                  size: 28,
                ),
                hintText: "Search with Meta AI",
                hintStyle: TextStyle(color: Colors.grey),
                filled: true,
                fillColor: Color(0xFF2B3036),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: GridView.count(
              crossAxisCount: 3,
              crossAxisSpacing: 2,
              mainAxisSpacing: 2,
              childAspectRatio: 0.9,
              children: List.generate(48, (index) {
                return GestureDetector(
                  onTap: () {},
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Image.asset(searchI[index]),
                        ),
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        image: DecorationImage(
                          image: AssetImage(searchI[index]),
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}