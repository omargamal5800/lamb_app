import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}
// this part is the main part of the app it contains the main function and the MyApp class which is the root of the app and it contains the HomePage class which is the main page of the app and it contains the LampWidget class which is the widget that contains the lamp and the button to toggle the lamp on and off.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'TahrirMob3',
      ),
      home: const HomePage(),
    );
  }
}
//thiis part is responsable for the static part of the app it contains the HomePage class which is the main page of the app and it contains the LampWidget class which is the widget that contains the lamp and the button to toggle the lamp on and off.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 255, 179, 0),
        centerTitle: true,
        title: const Text(
          'لمبة',
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 25,
            color: Colors.black,
          ),
        ),
      ),
      body: const SafeArea(
        child: Center(
          child: LampWidget(),
        ),
      ),
    );
  }
}
//this part is responsable for the dynamic part of the app it contains the LampWidget class which is the widget that contains the lamp and the button to toggle the lamp on and off and it contains the state of the lamp which is whether it is on or off and it contains the function to toggle the lamp on and off.
class LampWidget extends StatefulWidget {
  const LampWidget({super.key});

  @override
  State<LampWidget> createState() => _LampWidgetState();
}

class _LampWidgetState extends State<LampWidget> {
  bool isLightOn = true;
//the funcation witch on and off the lamb
  void toggleLamp() {
    setState(() {
      isLightOn = !isLightOn;
    });
  }
//this part is responsable for the UI of the app it contains the Container which is the background of the app and it contains the Column which is the main layout of the app and it contains the Text which is the text that shows whether the lamp is on or off and it contains the TextButton which is the button that toggles the lamp on and off and it contains the Image which is the image of the lamp that changes based on whether the lamp is on or off.
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      //control on the color of the background based on whether the lamp is on or off
      color: isLightOn
          ? const Color.fromARGB(255, 255, 179, 14)
          : Colors.black,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            //the part responsable for the text that shows whether the lamp is on or off
            isLightOn ? 'نورت الدنيا يا عم'
                      : 'نور يا مولانا',
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 30),
          //the condational part that shows the image of the lamp based on whether the lamp is on or off
          TextButton(
            onPressed: toggleLamp,
            child: Image.asset(
              isLightOn
                  ? 'image/image-1.png'
                  : 'image/image-2.png',
              width: 150,
              height: 150,
            ),
          ),
        ],
      ),
    );
  }
}
