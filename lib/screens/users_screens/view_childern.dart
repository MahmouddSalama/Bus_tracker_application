import 'package:bus_tracker/functions/get_size.dart';
import 'package:bus_tracker/screens/users_screens/view_child_details.dart';
import 'package:bus_tracker/widgets/custome_button.dart';
import 'package:flutter/material.dart';

import '../../statics/static_color.dart';
import '../../widgets/custome_text_filed.dart';

class ViewChildernScreen extends StatelessWidget {
  const ViewChildernScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: KprimaryColor,
        title: Text("View Children"),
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
                          return ViewChildDetails();
                        }));
                  },
                  title: Text("Child NAme"),
                  subtitle: Text("12 OLd"),
                  trailing: Icon(
                    Icons.arrow_forward_ios_outlined,
                    color: KsecondColor,
                  ),
                  leading: CircleAvatar(
                    radius: 30,
                    backgroundColor: KsecondColor,
                    child:
                    ClipRRect(borderRadius: BorderRadius.circular(50),child: Image.asset("assets/images/boy.png")),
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
      floatingActionButton: Builder(
        builder: (ctx) {
          return FloatingActionButton(
            onPressed: (){
              showBottomSheet(context: ctx, builder: (c){
                return Container(
                  width: GetSize.getWidth(ctx),
                  height: GetSize.getHight(ctx)*.6,
                  decoration: BoxDecoration(
                    color: KprimaryColor
                  ),
                  child: Column(
                    children: [
                      SizedBox(height: 20),
                      CustumeTextField(
                        ispass: false,
                        validetor: (v){},
                        labelText: 'Name',
                        hint: 'Ali',

                      ),
                      SizedBox(height: 5),

                      CustumeTextField(
                        ispass: false,
                        validetor: (v){},
                        labelText: 'Age',
                        hint: '13',
                        textInputType: TextInputType.number,
                      ),
                      SizedBox(height: 5),

                      CustumeTextField(
                        ispass: false,
                        validetor: (v){},
                        labelText: 'email',
                        hint: 'ali@gmail.com',
                        textInputType: TextInputType.emailAddress,
                      ),
                      SizedBox(height: 5),

                      CustumeTextField(
                        ispass: false,
                        validetor: (v){},
                        labelText: 'Phone',
                        hint: '0123456789',
                        textInputType: TextInputType.phone,
                      ),
                      SizedBox(height: 5),
                      CustumeTextField(
                        ispass: false,
                        validetor: (v){},
                        labelText: 'School Name',
                        hint: 'school name',
                        textInputType: TextInputType.name,
                      ),
                      SizedBox(height: 15),

                      CustomeButton(ontab: (){}, text: "Add")
                    ],
                  ),
                );
              });
            },
            backgroundColor: KsecondColor,
            child: Icon(Icons.add,color: Colors.white,),
          );
        }
      ),
    );
  }
}
