import 'package:flutter/material.dart';

import '../../models/bus_models.dart';
import '../../statics/static_color.dart';
import '../users_screens/bus_detales.dart';
import 'add_buses.dart';

class DriverBuses extends StatelessWidget {
  DriverBuses({super.key});

  BusModel busModel = BusModel(
    id: '4510265sd4f',
    driverID: '12454dsaf',
    model: '2015',
    licenseNumber: '123-kj',
    price: '15',
    image: 'assets/images/icons8-bus-94.png',
    year: '2023',
  );

  @override
  Widget build(BuildContext context) {


    return Scaffold(
        appBar: AppBar(
          backgroundColor: KprimaryColor,
          title: Text("Buses"),
          elevation: 0,
        ),
        body:  ListView.builder(
                 itemCount: 10,
                 itemBuilder: (context, i) {
                   return Padding(
                     padding: const EdgeInsets.all(5.0),
                     child: Column(
                       children: [
                         ListTile(
                           onTap: () {
                             Navigator.push(context,
                                 MaterialPageRoute(builder: (context) {
                                   return BusDetail(
                                       vehicle: busModel, user: "driver");
                                 }));
                           },
                           title: Text(busModel.licenseNumber),
                           subtitle: Text(busModel.model),
                           trailing: Icon(
                             Icons.arrow_forward_ios_outlined,
                             color: KsecondColor,
                           ),
                           leading: CircleAvatar(
                             radius: 30,
                             backgroundColor: KsecondColor,
                             child:
                             ClipRRect(borderRadius: BorderRadius.circular(50),child: Image.asset(busModel.image)),
                           ),
                         ),
                         Divider(
                           color: KsecondColor,
                           thickness: 1.2,
                         )
                       ],
                     ),
                   );
                 },
               ),

        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) {
              return AddBusScreen();
            }));
          },
          child: Icon(
            Icons.add,
          ),
          backgroundColor: KprimaryColor,
          elevation: 0,
        ));
  }
}
