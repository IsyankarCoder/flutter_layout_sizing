import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show debugPaintSizeEnabled;


void main() {
  debugPaintSizeEnabled=true;
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Layout Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home:  Scaffold(
        appBar:  AppBar(title: const Text('Flutter Layout Demo')),
        body: Center(child: buildExpandedImagesFlex()),
      
      )
    );
  }

  Widget buildOverflowingRow() =>
      // #docregion overflowing-row
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Image.asset('images/pic1.jpg'),
          Image.asset('images/pic2.jpg'),
          Image.asset('images/pic3.jpg'),
        ],
      );
  // #enddocregion overflowing-row


  Widget buildExpandedImages()=>
  //# doc region expanded images
  Row(
       crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: Image.asset('Images/pic1.jpg')),
        Expanded(child: Image.asset('Images/pic2.jpg')),
        Expanded(child: Image.asset('Images/pic3.jpg'))
        ],
  );
  //# doc endregion expanded images

  Widget buildExpandedImagesWithFlex()=>
  Row(crossAxisAlignment: .center,      
    children: [
           Expanded(child: Image.asset('Images/pic1.jpg')),
        Expanded(flex:2,child: Image.asset('Images/pic2.jpg')),
        Expanded(child: Image.asset('Images/pic3.jpg'))
  ]
  );
  
  Widget buildExpandedImagesFit()=>
  //# doc region expanded images
  Row(
       crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: Image.asset('Images/pic1.jpg',fit: BoxFit.fitHeight)),
        Expanded(child: Image.asset('Images/pic2.jpg',fit: BoxFit.fitHeight)),
        Expanded(child: Image.asset('Images/pic3.jpg',fit: BoxFit.fitHeight))
        ],
  );
  //# doc endregion expanded images

    
  Widget buildExpandedImagesFlex()=>
  //# doc region expanded images
Row(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Flexible(child: Image.asset('Images/pic1.jpg')),
    Flexible(flex: 2, child: Image.asset('Images/pic2.jpg')),
    Flexible(child: Image.asset('Images/pic3.jpg')),
  ],
);
  //# doc endregion expanded images
}

 

