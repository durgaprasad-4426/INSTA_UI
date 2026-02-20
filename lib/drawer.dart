import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class DrawerN extends StatefulWidget {
  const DrawerN({super.key});

  @override
  State<DrawerN> createState() => _DrawerNState();
}

class _DrawerNState extends State<DrawerN> {
  bool _isMode = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Visibility(
            visible: kIsWeb,
            child: Switch(
              value: _isMode,
              onChanged: (val) {
                setState(() {
                  _isMode = val;
                });
              },
            ),
          ),
          if (_isMode)
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(color: Colors.blue),
            ),
        ],
      ),
    );
  }
}
