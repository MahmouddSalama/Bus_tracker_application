import 'package:flutter/material.dart';
import '../../models/book_model.dart';
import '../../statics/static_color.dart';
import '../../widgets/auth_head.dart';
import '../../widgets/process_tile.dart';
import '../shared_screens/notification_screen.dart';
import '../shared_screens/presonal_info_screen.dart';
import 'buses_screen.dart';
import 'order_details.dart';
class DriverHome extends StatelessWidget {
   DriverHome({super.key});
  BookModel orderModel = BookModel(
    licenseNumber: '123-KB',
    username: 'john',
    userPhon: '0123456789',
    driverId: "fsad5415",
    location: '15105 - 1456',
    state: 'accept',
    userId: 'adsfasdf',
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
      body: ListView.builder(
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
                                return OrderDetails(bookModel:orderModel ,id: orderModel.driverId,);
                              }));
                        },
                        title: Text(orderModel.username),
                        subtitle: Text(orderModel.state),
                        trailing: Icon(
                          Icons.arrow_forward_ios_outlined,
                          color: KsecondColor,
                        ),
                        leading: CircleAvatar(
                          backgroundColor: KsecondColor,
                          radius: 30,
                          child: Image.asset("assets/images/icons8-bus-94.png"),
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
            ProcessTile(text: "Orders", function: (){
              Navigator.pop(context);
            }, iconData: Icons.book),

            ProcessTile(text: "Buses", function: (){
              print("Busses");
              Navigator.push(context, MaterialPageRoute(
                  builder: (ctx){
                    return DriverBuses();
                  }
              ));
            }, iconData: Icons.bus_alert_rounded),
            Spacer(),
            ProcessTile(text: "LogOut", function: (){
             // Auth.logOut(context);
            }, iconData: Icons.logout),
            SizedBox(height: 30)

          ],
        ),
      ),
    );
  }
}
