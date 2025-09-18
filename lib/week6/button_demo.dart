import 'package:flutter/material.dart';

class ButtonDemo extends StatelessWidget {
  const ButtonDemo({super.key});
  
  Widget createIconButton() {
    return  OverflowBar(
              alignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: Icon(Icons.volume_up, color: Colors.red),
                  onPressed: () {
                    debugPrint('icon button');
                  },
                ),
                Ink(
                  decoration: ShapeDecoration(
                    shape: CircleBorder(),
                    color: Colors.blue,
                  ),
                  child: IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.android ,color: Colors.white,),
                  ),
                ),
              ],
            );
  }
 
 Widget createOutlineButton () {
  return OverflowBar(
    children: [
      OutlinedButton(onPressed: () {}, child: Text('OutlineButton')),
      SizedBox(width: 8,),
      OutlinedButton(onPressed: () {},
      style: OutlinedButton.styleFrom(
        //
      ),
       child: Text('OutlineButton')),
       
    ],
  );
 }

 Widget creatButtons() {
  return OverflowBar(
    children: [
      TextButton(onPressed: () {}, child: Text('Text Button')),
      ElevatedButton(onPressed: () {}, child: Text('Elevated Button')),
      FilledButton(onPressed: () {}, child: Text('Filled Button')),
      FilledButton(onPressed: () {},
      style: FilledButton.styleFrom(backgroundColor: Colors.red),
       child: Text('Filled button'))
    ],
  );
 }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
           createIconButton(),
           creatButtons(),
          ],
        ),
      ),
    );
  }
}
