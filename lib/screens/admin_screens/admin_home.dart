import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:bus_tracker/screens/admin_screens/view_driver.dart';
import 'package:bus_tracker/screens/admin_screens/view_users.dart';


import 'package:flutter/material.dart';

import '../../functions/get_size.dart';
import '../../statics/static_color.dart';
import '../../widgets/custome_button.dart';

class HomeAdmin extends StatelessWidget {
  const HomeAdmin({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: KprimaryColor,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(width: GetSize.getWidth(context)),
          Container(
            width: 300,
            height:  230,
            child: Image.asset(logo,
              fit: BoxFit.fill,
            ),
          ),
          SizedBox(height: 20),
          const Text("Bus tracker",
            style: TextStyle(
                fontFamily: "Pacifico",
                color: Colors.black,
                fontSize: 23,
                fontWeight: FontWeight.w600
            ),
          ),
          SizedBox(height: 20),
          DefaultTextStyle(
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
            child: AnimatedTextKit(
              animatedTexts: [
                WavyAnimatedText('Bus tracker ',textStyle: TextStyle(color: KsecondColor)),
                WavyAnimatedText('Social App',textStyle: TextStyle(color: KsecondColor)),
              ],
              isRepeatingAnimation: true,
              onTap: () {
                print("Tap Event");
              },
            ),
          ),
          SizedBox(height: 30),
          CircularProgressIndicator(
            color: Colors.white,
          ),
          SizedBox(height: 50),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Flexible(
                  child: CustomeButton(
                    text: "View Users",
                    ontab: (){
                      Navigator.push(context,MaterialPageRoute(builder: (context){
                        return ViewUsers();
                      }));
                    },
                  ),
                ),
                SizedBox(width: 20),
                Flexible(
                  child: CustomeButton(
                    text: "View Driver",
                    ontab: (){
                      Navigator.push(context,MaterialPageRoute(builder: (context){
                        return ViewDrivers();
                      }));
                    },
                  ),
                ),
              ],
            ),
          ),
          CustomeButton(ontab: (){}, text: 'Log-out')
        ],
      ),
    );
  }
}
