//6631501060

import 'package:flutter/material.dart';

class Fishing extends StatefulWidget {
  const Fishing({super.key});

  @override
  State<Fishing> createState() => _FishingState();
}

class _FishingState extends State<Fishing> {
  // Fish data
  List fish = [
    {
      'name': 'AnglerFish',
      'price': 20,
      'image': 'assets/images/fish/anglerfish.png',
    },
    {
      'name': 'NeonTerTra',
      'price': 10,
      'image': 'assets/images/fish/neon-tetra.png',
    },
    {
      'name': 'Puffer',
      'price': 5,
      'image': 'assets/images/fish/puffer-fish.png',
    },
    {'name': 'Shark', 'price': 10, 'image': 'assets/images/fish/shark.png'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text(
          'Fishing Game',
          style: TextStyle(color: Colors.white),
        ),
      ),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        
        children: [
          
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text('Worms: '),
              Icon(Icons.waves_rounded, color: Colors.red),
              Icon(Icons.waves_rounded, color: Colors.red),
              Icon(Icons.waves_rounded, color: Colors.red),
              Icon(Icons.waves_rounded, color: Colors.red),
              Icon(Icons.waves_rounded, color: Colors.red),
            ],
          ),
          // Icon(Icons.coins)
          Expanded(child: Image.asset('asset/images/fisherman.png', width: 200, height: 200,)),

          FilledButton(onPressed: () {}, child: Text('Fishing'), style: FilledButton.styleFrom(
            backgroundColor: Colors.green,
          ),),
          FilledButton(onPressed: () {}, child: Text('Reset',), style: FilledButton.styleFrom(backgroundColor: Colors.red),)
        ],
        
      ),
    );
  }
}
