
import 'package:bus_tracker/screens/users_screens/view_childern.dart';
import 'package:flutter/material.dart';

import '../../models/bus_models.dart';
import '../../statics/static_color.dart';
import '../../widgets/auth_head.dart';
import '../../widgets/process_tile.dart';
import '../shared_screens/notification_screen.dart';
import '../shared_screens/presonal_info_screen.dart';
import 'booking-screens.dart';
import 'bus_detales.dart';

class UserHome extends StatelessWidget {
   UserHome({super.key});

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
        actions: [
          IconButton(onPressed: (){
            Navigator.push(context,
                MaterialPageRoute(builder: (context) {
                  return NotificationScreen();
                }));
          }, icon: Icon(Icons.notification_important,color: KsecondColor,)),
        ],
        backgroundColor: KprimaryColor,
        title: Text("Home"),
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
                                      vehicle: busModel, user: "users");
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
      drawer: Drawer(
        backgroundColor: KprimaryColor,
        elevation: 0,
        child: Column(
          children: [
            AuthHead(name: ""),
            Divider(color: KsecondColor,thickness: 1.2,),

            ProcessTile(text: "Profile", function: (){
              Navigator.push(context, MaterialPageRoute(
                builder: (context){
                  return ProfileScreen();
                }
              ));
            }, iconData: Icons.person),
            ProcessTile(text: "View Child", function: (){
              Navigator.push(context, MaterialPageRoute(
                  builder: (context){
                    return ViewChildernScreen();
                  }
              ));
            }, iconData: Icons.child_care),
            ProcessTile(text: "Buses", function: (){
              Navigator.pop(context);
            }, iconData: Icons.bus_alert_rounded),
            ProcessTile(text: "Bookings", function: (){
              Navigator.push(context, MaterialPageRoute(
                  builder: (context){
                    return BookingScreen(vehicle: busModel);
                  }
              ));
            }, iconData: Icons.book),
            Spacer(),
            ProcessTile(text: "LogOut", function: (){
              //Auth.logOut(context);
            }, iconData: Icons.logout),
            SizedBox(height: 30)

          ],
        ),
      ),
    );
  }
}
