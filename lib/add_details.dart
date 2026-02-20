import 'package:flutter/material.dart';
import 'package:insta_scrn/instascrn.dart';

class AddDetails extends StatelessWidget {
  const AddDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Instascrn(),
          Column(
            children: [
              Spacer(flex: 1),
              Expanded(
                child: Container(
                  width: double.infinity,
                  height: double.infinity,
                  decoration: BoxDecoration(
                    color: Color(0xFF2B3036),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(32),
                      topRight: Radius.circular(32)
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      spacing: 8,
                      children: [
                        Text(
                          "Create",
                          style: TextStyle(color: Colors.white, fontSize: 24),
                        ),
                        rowA(Icons.ondemand_video_outlined, "Reel"),
                        rowA(Icons.grid_on_outlined, "Post"),
                        rowA(Icons.add_circle_outline_outlined, "Story"),
                        rowA(Icons.favorite_border_outlined, "Story highlight"),
                        rowA(Icons.sensors_outlined, "Live"),
                        rowA(Icons.auto_awesome, "AI"),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget rowA(IconData icn, String txt) {
    return Row(
      spacing: 16,
      children: [
        IconButton(
          onPressed: () {},
          icon: Icon(icn, color: Colors.white, size: 28),
        ),
        Text(txt, style: TextStyle(color: Colors.white, fontSize: 16)),
      ],
    );
  }
}
