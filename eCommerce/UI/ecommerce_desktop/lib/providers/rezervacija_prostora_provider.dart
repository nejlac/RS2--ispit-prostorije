import 'dart:convert';

import 'package:ecommerce_desktop/model/product.dart';
import 'package:ecommerce_desktop/model/rezervacija_prostora.dart';
import 'package:ecommerce_desktop/providers/base_provider.dart';

class RezervacijaProstoraProvider extends BaseProvider<RezervacijaProstora> {
  RezervacijaProstoraProvider() : super("RezervacijaProstora");

  @override
  RezervacijaProstora fromJson(dynamic json) {
    return RezervacijaProstora.fromJson(json);
  }
}