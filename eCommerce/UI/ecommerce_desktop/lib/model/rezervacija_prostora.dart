import 'package:ecommerce_desktop/model/radni_prostor.dart';
import 'package:ecommerce_desktop/model/status_rezervacije.dart';
import 'package:ecommerce_desktop/model/user.dart';
import 'package:json_annotation/json_annotation.dart';


part 'rezervacija_prostora.g.dart';
@JsonSerializable()
class RezervacijaProstora {
  final int id;
  final int radniProstorId;
  final RadniProstor? radniProstor;
  final int korisnikId;
  final User? korisnik;
  final DateTime pocetakRezervacije;
  final int trajanjeRezervacije;
  final String? napomena;
  final StatusRezervacije status;


RezervacijaProstora(this.id, this.radniProstorId, this.radniProstor, this.korisnikId, this.korisnik, this.pocetakRezervacije, this.trajanjeRezervacije, this.napomena, this.status);

factory RezervacijaProstora.fromJson(Map<String, dynamic> json) => _$RezervacijaProstoraFromJson(json);
Map<String,dynamic>toJson()=>_$RezervacijaProstoraToJson(this);
}