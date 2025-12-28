import 'dart:io';


import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

import '../../functions/get_image.dart';
import '../../functions/get_size.dart';
import '../../models/bus_models.dart';
import '../../statics/static_color.dart';
import '../../widgets/auth_head.dart';
import '../../widgets/custome_button.dart';
import '../../widgets/custome_text_filed.dart';

class AddBusScreen extends StatefulWidget {
  AddBusScreen({super.key});

  @override
  State<AddBusScreen> createState() => _AddBusScreenState();
}

class _AddBusScreenState extends State<AddBusScreen> {
  TextEditingController modelController = TextEditingController();

  TextEditingController licenseController = TextEditingController();

  TextEditingController priceController = TextEditingController();

  TextEditingController yearController = TextEditingController();

  List<String> list = <String>['Driver', 'User'];

  String dropdownValue = 'User';

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    modelController.dispose();
    licenseController.dispose();
    priceController.dispose();
    yearController.dispose();
  }

  String? email;

  String? name;

  String? password;

  String? fatherCode;

  String? age;

  bool islodaing = false;

  GlobalKey<FormState> formKey = GlobalKey();
  File? image;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: KprimaryColor,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: ModalProgressHUD(
          inAsyncCall: islodaing,
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    height: GetSize.getHight(context) * .15,
                    width: GetSize.getWidth(context),
                  ),
                  Container(
                    width: GetSize.getWidth(context) * .3,
                    height: GetSize.getHight(context) * .15,
                    decoration: BoxDecoration(
                        border: Border.all(color: KsecondColor),
                        borderRadius: BorderRadius.circular(6)),
                    child: Center(
                      child: image == null
                          ? IconButton(
                              onPressed: () async {
                                image = await GetImage.getImage();
                                setState(() {});
                              },
                              icon: Icon(
                                Icons.upload_rounded,
                                color: KsecondColor,
                                size: 30,
                              ))
                          : Image.file(
                              image!,
                              fit: BoxFit.fill,
                            ),
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  CustumeTextField(
                    labelText: 'Model',
                    ispass: false,
                    validetor: (value) {
                      if (value.isEmpty) {
                        return 'enter valid Model';
                      }
                      return null; // Validation passed
                    },
                    onchange: (data) {
                      name = data;
                      setState(() {});
                    },
                    hint: "2021",
                    textEditingController: modelController,
                    textInputType: TextInputType.number,
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  CustumeTextField(
                    labelText: "License Number;",
                    ispass: false,
                    validetor: (value) {
                      if (value.isEmpty) {
                        return 'Enter valid licenseNumber';
                      }

                      return null; // Validation passed
                    },
                    onchange: (data) {
                      email = data;
                      setState(() {});
                    },
                    textEditingController: licenseController,
                    textInputType: TextInputType.text,
                    hint: "BT-556",
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  CustumeTextField(
                    labelText: "Price",
                    validetor: (data) {
                      if (data.isEmpty) {
                        return 'Enter valid price';
                      }
                      // Simple password length check
                      return null; // Validation passed
                    },
                    onchange: (data) {
                      password = data;
                      setState(() {});
                    },
                    hint: "22",
                    ispass: false,
                    textEditingController: priceController,
                    textInputType: TextInputType.number,
                  ),
                  const SizedBox(height: 10),
                  CustumeTextField(
                      labelText: "Year",
                      validetor: (data) {
                        if (data.isEmpty) {
                          return 'Enter valid year';
                        }
                        // Simple password length check
                        return null; // Validation passed
                      },
                      onchange: (data) {
                        password = data;
                        setState(() {});
                      },
                      hint: "2002",
                      ispass: false,
                      textEditingController: yearController,
                      textInputType: TextInputType.phone),
                  CustomeButton(
                    text: "Add",
                    ontab: () async {
                      BusModel b = BusModel(
                        id: 'id',
                        driverID: "driverID",
                        model: modelController.text,
                        licenseNumber: licenseController.text,
                        price: priceController.text,
                        image: "image",
                        year: yearController.text,
                      );
                      addBus(busModel: b);
                    },
                  ),
                  const SizedBox(height: 20),
                  const SizedBox(
                    height: 50,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
  void addBus({busModel}) async{
    print("login");

    if (formKey.currentState!.validate()){
      islodaing = true;
      setState(() {});
      //await DriverServices.addBus(context, busModel: busModel, file: image!);
      modelController.clear();
      licenseController.clear();
      priceController.clear();
      yearController.clear();
      islodaing = false;
      setState(() {});
    }
  }
}
