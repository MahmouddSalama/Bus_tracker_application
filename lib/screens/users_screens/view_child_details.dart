
import 'package:flutter/material.dart';

import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../models/user_model.dart';
import '../../statics/static_color.dart';
import '../../widgets/custome_button.dart';
import '../../widgets/custome_text_filed.dart';

class ViewChildDetails extends StatefulWidget {
  ViewChildDetails({super.key});

  @override
  State<ViewChildDetails> createState() => _ViewChildDetailsState();
}

class _ViewChildDetailsState extends State<ViewChildDetails> {
  String? currentText;
  GlobalKey<FormState> formKey = GlobalKey();
  GlobalKey<FormState> formKey2 = GlobalKey();
  bool isload = false;
  UserModel userModel = UserModel(
      admin: false,
      name: 'Jack',
      email: 'jack.email@gmail.com',
      password: '123',
      id: '1',
      age: '22',
      phone: "0123456789",
      rule: 'boy'
  );

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    Size size = MediaQuery.of(context).size;
    return Scaffold(
        appBar: AppBar(
          backgroundColor: KprimaryColor,
          elevation: 0,
          centerTitle: true,
          title: const Text(
            "Boy Name",
            style: TextStyle(
                fontSize: 22, fontFamily: "Pacifico", color: Colors.black),
          ),
        ),
        body:  Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: SingleChildScrollView(
            child: Builder(builder: (ctx) {
              return Column(
                children: [
                  SizedBox(height: 50),
                  Text(
                    "Name : ${userModel.name}",
                    style: TextStyle(fontSize: 18),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Divider(
                    color: KsecondColor,
                    thickness: 1.2,
                  ),
                  buildColumn(
                      text: "Name : ${userModel.name}", icon: Icons.person),
                  buildColumn(
                      text: "Email : ${userModel.email}", icon: Icons.email),
                  buildColumn(
                      text: "Phone : ${userModel.phone}", icon: Icons.phone),
                  buildColumn(
                      text: "Age : ${userModel.age}", icon: Icons.person_2),
                  buildColumn(
                      text: "Rule : ${userModel.rule}", icon: Icons.code),

                  QrImageView(
                    data: 'boy-ID-123',
                    version: QrVersions.auto,
                    size: 100.0,
                  ),

                  SizedBox(height: 20),
                  CustomeButton(ontab: (){
                    //Auth.logOut(context);
                  }, text: "Edit",color: KsecondColor),
                ],
              );
            }),
          ),
        )


    );}

  Column buildColumn({text, icon, function}) {
    return Column(
      children: [
        ListTile(
          onTap: function,
          title: Text(text),
          leading: Icon(
            icon,
            color: KsecondColor,
          ),
        ),
        Divider(
          color: KsecondColor,
          thickness: 1.2,
        )
      ],
    );
  }
}
