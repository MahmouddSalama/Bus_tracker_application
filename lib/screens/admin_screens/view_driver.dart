import '../../statics/static_color.dart';
import 'package:flutter/material.dart';
class ViewDrivers extends StatefulWidget {

  @override
  State<ViewDrivers> createState() => _ViewDriversState();
}

class _ViewDriversState extends State<ViewDrivers> {
  bool block=false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("View Driver"),
        elevation: 0,
        backgroundColor: KprimaryColor,
      ),
      body: ListView.builder(
        itemBuilder: (context, i) {
          return Padding(
            padding: const EdgeInsets.all(5.0),
            child: Column(
              children: [
                ListTile(
                  onTap: () {

                  },
                  title: Text("Driver name"),
                  subtitle: Text("License Number"),
                  trailing: Container(
                    width: 150,
                    child: Row(
                      children: [
                        Text('block'),
                        Switch(value: block, onChanged: (v){
                          setState(() {
                            block=!block;
                          });
                        }),
                        Text('Unblock')
                      ],
                    ),
                  ),
                  leading: CircleAvatar(
                    backgroundColor: KsecondColor,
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
    );
  }
}
