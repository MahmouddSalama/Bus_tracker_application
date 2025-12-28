import 'package:flutter/material.dart';

import '../../models/bus_models.dart';
import '../../statics/static_color.dart';
import 'order_screen.dart';



class BusDetail extends StatelessWidget {
  final BusModel vehicle;

  // final String? name;
  // final int? price;
  // final String? image;
  // final Color? color;
  // final String? description;

  const BusDetail(
      {Key? key,
        required this.user,
        required this.vehicle,
        // this.name,
        // this.price,
        // this.image,
        // this.color,
        // this.description
      })
      : super(key: key);
final String user;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: KprimaryColor,
        title: Text("Bus"),
        elevation: 0,
      ),
      body: Column(
        // physics: const BouncingScrollPhysics(),
        children: [
          SizedBox(height: 2),
          Hero(
            tag: vehicle.image,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(30),
              child: Image.asset(
                vehicle.image,
                height: 300,
                fit: BoxFit.fill,
              ),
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
                     user=='driver'?SizedBox() : TextButton(
                          onPressed: () {
                            Navigator.push(context,
                                MaterialPageRoute(builder: (context) {
                                  return OrderScreen(vehicle: vehicle,);
                                }));
                          },
                          style: TextButton.styleFrom(
                            fixedSize: Size(double.infinity, 8.0),
                            //primary: Colors.black,
                            backgroundColor: KsecondColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                          ),
                          child: Text(
                            "Order Now",
                            style: TextStyle(
                              fontSize: 13,
                             color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ))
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
