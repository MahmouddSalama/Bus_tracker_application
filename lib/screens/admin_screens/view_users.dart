import '../../statics/static_color.dart';
import 'package:flutter/material.dart';
class ViewUsers extends StatefulWidget {
   ViewUsers({super.key});

  @override
  State<ViewUsers> createState() => _ViewUsersState();
}

class _ViewUsersState extends State<ViewUsers> {
  bool block=false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("View Users"),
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
                  title: Text("User name"),
                  subtitle: Text("0123456789"),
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
