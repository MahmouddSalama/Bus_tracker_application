
import 'package:flutter/material.dart';

import '../../functions/get_size.dart';
import '../../models/book_model.dart';
import '../../statics/static_color.dart';
import '../shared_screens/chat_screen.dart';
class OrderDetails extends StatelessWidget {
  const OrderDetails({super.key,required this.bookModel,required this.id});
final BookModel bookModel;
final String id;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            icon: Icon(Icons.message),
            onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context){
                return ChatScreen();
              }));
            },
          )
        ],
        backgroundColor: KprimaryColor,
        title: Text("Order"),
        elevation: 0,
      ),
      body: Column(
        // physics: const BouncingScrollPhysics(),
        children: [
          SizedBox(height: 2),
          Hero(
            tag: "assets/images/icons8-bus-94.png",
            child: Image.asset(
              "assets/images/icons8-bus-94.png",
              height: 300,
              fit: BoxFit.contain,
            ),
          ),
          const Spacer(),
          Container(
            decoration: BoxDecoration(
              color: KprimaryColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(40.0),
                topRight: Radius.circular(40.0),
              ),
            ),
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
                            'LicenseNumber '+bookModel.licenseNumber,
                            style: TextStyle(
                              fontSize: 25,
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        "User name : ${bookModel.username}",
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.black,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Text(
                        "User Phone : ${bookModel.userPhon}",
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.black,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Text(
                        "ID : ${bookModel.driverId}",
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.black,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 38.0),
                      Text(
                        "State",
                        style: TextStyle(
                          fontSize: 19,
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        bookModel.state!,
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
                          Container(
                            width: GetSize.getWidth(context)*.6,
                            child: TextButton(
                                onPressed: () {
                                  //OrderServices.updatestate(context, id);
                                },
                                style: TextButton.styleFrom(
                                  fixedSize: Size(double.infinity, 8.0),

                                  backgroundColor: Colors.black,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10.0),
                                  ),
                                ),
                                child: Text(
                                  "Accept",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                  ),
                                )),
                          ),
                          Container(
                            width: GetSize.getWidth(context)*.2,
                            child: TextButton(
                                onPressed: () {
                                 // OrderServices.delete(context, id);
                                },
                                style: TextButton.styleFrom(
                                  fixedSize: Size(double.infinity, 8.0),
                                  //primary: Colors.white,
                                  backgroundColor: Colors.red,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10.0),
                                  ),
                                ),
                                child: Text(
                                  "Cancel",
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                                )),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
