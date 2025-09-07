import 'package:ecommerce_desktop/layouts/master_screen.dart';
import 'package:ecommerce_desktop/model/product.dart';
import 'package:ecommerce_desktop/model/radni_prostor.dart';
import 'package:ecommerce_desktop/model/rezervacija_prostora.dart';
import 'package:ecommerce_desktop/model/search_result.dart';
import 'package:ecommerce_desktop/model/status_rezervacije.dart';
import 'package:ecommerce_desktop/model/user.dart';
import 'package:ecommerce_desktop/providers/auth_provider.dart';
import 'package:ecommerce_desktop/providers/radni_prostor_provider.dart';
import 'package:ecommerce_desktop/providers/rezervacija_prostora_provider.dart';
import 'package:ecommerce_desktop/providers/user_provider.dart';
import 'package:ecommerce_desktop/providers/utils.dart';
import 'package:ecommerce_desktop/screens/product_details_screen.dart';
import 'package:ecommerce_desktop/screens/rezervacija_prostora_new.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ecommerce_desktop/providers/product_provider.dart';

import 'package:flutter_form_builder/flutter_form_builder.dart';

class RezervacijaProstoraList extends StatefulWidget {
  const RezervacijaProstoraList({super.key});

  @override
  State<RezervacijaProstoraList> createState() => _RezervacijaProstoraState();
}

class _RezervacijaProstoraState extends State<RezervacijaProstoraList> {
  late RezervacijaProstoraProvider rezervacijaProstoraProvider;
  late RadniProstorProvider radniProstorProvider;
  late UserProvider userProvider;

   List<User>?users;
   SearchResult<RadniProstor>? radniProstori;
  Map<String,dynamic> _filterProstora={"retrieveAll":true};
   Map<String,dynamic> _filter={"retrieveAll":true};
   SearchResult<RezervacijaProstora>? rezervacijeProstora;

  TextEditingController searchController = TextEditingController();

  SearchResult<Product>? products;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    rezervacijaProstoraProvider =   Provider.of<RezervacijaProstoraProvider>(context, listen: false);
    radniProstorProvider=  Provider.of<RadniProstorProvider>(context, listen: false);
    userProvider=  Provider.of<UserProvider>(context, listen: false);
    _loadData();
  }

  @override
  Widget build(BuildContext context) {
    return MasterScreen(
      title: "Rezervacija prostora ",
      child: Center(
        child: Column(
          children: [
            _buildNewButton(),
            _buildSearch(),
            _buildResultView()
          ],
        ),
      ),
    );
  }


_loadData()async{
  var rp = await radniProstorProvider.get(filter: _filterProstora);
  var u=await userProvider.getUsers({});
  var rez=await rezervacijaProstoraProvider.get(filter: _filter);
  /*var username=AuthProvider.username;
  Map<String,dynamic>_filterUsera={"retrieveAll":true};
  _filterUsera['username']=username;
  var userr=await userProvider.get(filter:_filterUsera);
  print(userr.items?.firstOrNull?.firstName);*/
  setState(() {
    radniProstori=rp;
    users=u;
    rezervacijeProstora=rez;
  });
}

 _buildNewButton(){
return Row(children: [FilledButton(onPressed: (){
  Navigator.push(context, MaterialPageRoute(builder: (context) => RezervacijaProstoraNew(rezervacijaProstora: null)));
}, child: Text("Nova rezervacija"))],);
 }
  _buildSearch(){
     return FormBuilder(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              
              
              Row(
                children: [
                  Expanded(
                      child: FormBuilderDropdown(
                    name: "status",
                    decoration: InputDecoration(labelText: "Status"),
                    items: StatusRezervacije.values
                            .map((e) => DropdownMenuItem(
                                value: e, child: Text(e.name)))
                            .toList() ,
                        onChanged: (value){
                          _filter['status']=value?.index;
                          _loadData();
                        },
                  )),
                 
                ],
              ),
              FormBuilderDateTimePicker(
                name: "pocetakRezervacije",
                //inputType: InputType.date,
                decoration: InputDecoration(labelText: "Pocetak rezervacije"),
                //valueTransformer: (value) => value?.toIso8601String(),
                onChanged: (value) {
                  _filter['pocetakRezervacije']=(value as DateTime).toIso8601String();
                  _loadData();
                },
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
  

  Widget _buildResultView() {
    return Expanded(child: Container(
      width: double.infinity,
      child: SingleChildScrollView(
        child: DataTable(
        columns: [
          DataColumn(label: Text("Radni prostor")),
          DataColumn(label: Text("Korisnik")),
          DataColumn(label: Text("Pocetak rezervacije")), 
          DataColumn(label: Text("Trajanje rezervacije")),
          DataColumn(label: Text("Status")),
        ],
        rows: rezervacijeProstora?.items?.map((e) => DataRow(
          onSelectChanged: (value) {
           // Navigator.push(context, MaterialPageRoute(builder: (context) => ProductDetailsScreen(product: e)));
          },
          cells: [
            DataCell(Text(e.radniProstor!.oznaka)),
            DataCell(Text(e.korisnik!.fullName)),
            DataCell(Text(e.pocetakRezervacije.toIso8601String())),
            DataCell(Text(formatNumber(e.trajanjeRezervacije))),
            DataCell(Text(e.status.name)),
          ])).toList() ?? [],
      ),
      ),
    ));
  }

}
