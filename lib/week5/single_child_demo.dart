import 'package:flutter/material.dart';

class SingleChildDemo extends StatelessWidget {
  const SingleChildDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(),
      body: SafeArea(
        // Align is (x,y) -1<=y<=1 and (0,0) is at the parent's center
        child: Align(alignment: Alignment(0, -1), child: Text('Single child')),
      ),
    );
  }
}
