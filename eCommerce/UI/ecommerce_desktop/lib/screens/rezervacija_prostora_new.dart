import 'dart:convert';
import 'dart:io';

import 'package:ecommerce_desktop/layouts/master_screen.dart';
import 'package:ecommerce_desktop/model/product.dart';
import 'package:ecommerce_desktop/model/product_type.dart';
import 'package:ecommerce_desktop/model/radni_prostor.dart';
import 'package:ecommerce_desktop/model/rezervacija_prostora.dart';
import 'package:ecommerce_desktop/model/search_result.dart';
import 'package:ecommerce_desktop/model/status_rezervacije.dart';
import 'package:ecommerce_desktop/model/unit_of_measure.dart';
import 'package:ecommerce_desktop/model/user.dart';
import 'package:ecommerce_desktop/providers/product_provider.dart';
import 'package:ecommerce_desktop/providers/product_type_provider.dart';
import 'package:ecommerce_desktop/providers/radni_prostor_provider.dart';
import 'package:ecommerce_desktop/providers/rezervacija_prostora_provider.dart';
import 'package:ecommerce_desktop/providers/unit_of_measure_provider.dart';
import 'package:ecommerce_desktop/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
// import 'package:file_picker/file_picker.dart';

class RezervacijaProstoraNew extends StatefulWidget {
  RezervacijaProstora? rezervacijaProstora;
  RezervacijaProstoraNew( {super.key, this.rezervacijaProstora});

  @override
  State<RezervacijaProstoraNew> createState() => _RezervacijaProstoraState();
}

class _RezervacijaProstoraState extends State<RezervacijaProstoraNew> {
  final formKey = GlobalKey<FormBuilderState>();

  Map<String, dynamic> _initalValue = {};

  late RezervacijaProstoraProvider rezervacijaProstoraProvider;
  late RadniProstorProvider radniProstorProvider;
  late UserProvider userProvider;

   List<User>?users;
   SearchResult<RadniProstor>? radniProstori;
  Map<String,dynamic> _filterProstora={"retrieveAll":true};
   Map<String,dynamic> _filter={"retrieveAll":true};
   SearchResult<RezervacijaProstora>? rezervacijeProstora;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    userProvider = Provider.of<UserProvider>(context, listen: false);
    radniProstorProvider =
        Provider.of<RadniProstorProvider>(context, listen: false);
    rezervacijaProstoraProvider =
        Provider.of<RezervacijaProstoraProvider>(context, listen: false);

   /* _initalValue = {
      "name": widget.product?.name,
      "code": widget.product?.code,
      "unitOfMeasureId": widget.product?.unitOfMeasureId,
      "productTypeId": widget.product?.productTypeId,
      "price": widget.product?.price?.toString(),
    };
    print("widget.product");
    print(_initalValue);*/

    initFormData();
  }

  initFormData() async {
    users = await userProvider.getUsers({});
    radniProstori = await radniProstorProvider.get(filter: _filterProstora);

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MasterScreen(
      title: "Nova rezervacija",
      child: Column(children: [
        _buildForm(),
        _buildSaveButton()
      ],),
    );
  }

  Widget _buildSaveButton() {
    return ElevatedButton(
      onPressed: () async {
        formKey.currentState?.saveAndValidate();
        if (formKey.currentState?.validate() ?? false) {
          print(formKey.currentState?.value.toString());
          var request = Map.from(formKey.currentState?.value ?? {});
          if (widget.rezervacijaProstora == null) {
            widget.rezervacijaProstora = await rezervacijaProstoraProvider.insert(request);
          } else {
            widget.rezervacijaProstora = await rezervacijaProstoraProvider.update(widget.rezervacijaProstora!.id, request);
          }
        }
      },
      child: Text("Save"),
    );
  }
  

  Widget _buildForm() {
    if (isLoading) {
      return Center(child: CircularProgressIndicator());
    }

    return FormBuilder(
        key: formKey,
        initialValue: _initalValue,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              FormBuilderTextField(
                name: "trajanjeRezervacije",
                decoration: InputDecoration(labelText: "trajanjeRezervacije"),
                keyboardType: TextInputType.number,
                validator: (value) => value==null? 'required':null,),
              
              FormBuilderTextField(
                name: "napomena",
                decoration: InputDecoration(labelText: "Napomena"),
              ),
              Row(
                children: [
                  Expanded(
                      child: FormBuilderDropdown(
                    name: "radniProstorId",
                    decoration: InputDecoration(labelText: "Radni prostor"),
                    items: radniProstori!.items
                            !.map((e) => DropdownMenuItem(
                                value: e.id, child: Text(e.oznaka)))
                            .toList() ??
                        [],
                  )),
                  Expanded(
                      child: FormBuilderDropdown(
                    name: "korisnikId",
                    decoration: InputDecoration(labelText: "Korisnik"),
                    items: users
                            ?.map((e) => DropdownMenuItem(
                                value: e.id, child: Text(e.fullName)))
                            .toList() ??
                        [],
                  )),
                  Expanded(
                      child: FormBuilderDropdown(
                    name: "status",
                    decoration: InputDecoration(labelText: "Status"),
                    items: StatusRezervacije.values
                            .map((e) => DropdownMenuItem(
                                value: e.index, child: Text(e.name)))
                            .toList() ??
                        [],
                  ))
                ],
              ),
              FormBuilderDateTimePicker(
                name: "pocetakRezervacije",
                decoration: InputDecoration(labelText: "Pocetak rezervacije"),
                inputType: InputType.date,
                valueTransformer: (value) => value?.toIso8601String(),
              ),
              // Row(
              //   children: [
              //     Expanded(
              //         child: FormBuilderField(
              //             name: "image",
              //             builder: (FormFieldState<dynamic> field) {
              //               return TextButton(
              //                 onPressed: () async {
              //                   FilePickerResult? result =
              //                       await FilePicker.platform.pickFiles();
              //                   if (result != null) {
              //                     _image = File(result.files.single.path!);
              //                     _base64Image = base64Encode(_image!.readAsBytesSync());
              //                   }
              //                 },
              //                 child: Text("Upload Image"),
              //               );
              //             }))
              //   ],
              // )
            ],
          ),
        ));
  }
}
