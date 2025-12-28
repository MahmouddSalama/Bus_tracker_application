
import 'package:flutter/material.dart';

import '../../models/bus_models.dart';
import '../../statics/static_color.dart';
import '../shared_screens/chat_screen.dart';
class BookingScreen extends StatelessWidget {
  const BookingScreen({super.key,required this.vehicle});
  final BusModel vehicle;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: KprimaryColor,
        title: Text("Orders"),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 2),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: KsecondColor),
                  borderRadius:  BorderRadius.circular(15),),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(30.0, 30.0, 30.0, 20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Model '+vehicle.model,
                                style: TextStyle(
                                  fontSize: 25,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          Text(
                            "Price ${vehicle.price}.\$",
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.black,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          Text(
                            "LicenseNumber ${vehicle.licenseNumber}.\$",
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.black,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          Text(
                            "Joining year ${vehicle.year}.\$",
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.black,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          const SizedBox(height: 38.0),
                          Text(
                            "Description",
                            style: TextStyle(
                              fontSize: 19,
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            vehicle.price!,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.black,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          const SizedBox(height: 38.0),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [

                              BookingButton(text: 'Cancel',color: Colors.red,func: (){

                              }),
                              BookingButton(text: 'Chat',color: KsecondColor,func: (){
                                Navigator.push(context, MaterialPageRoute(
                                    builder: (context){
                                      return ChatScreen();
                                    }
                                ));
                              }),
                            ],
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class BookingButton extends StatelessWidget {
  const BookingButton({
    required this.func,
    required this.text,
    required this.color,
    super.key,
  });
  final String text;
  final VoidCallback func;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return TextButton(
        onPressed: func,
        style: TextButton.styleFrom(
          fixedSize: Size(double.infinity, 8.0),
          //primary: Colors.black,
          backgroundColor: color,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 13,
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ));
  }
}
