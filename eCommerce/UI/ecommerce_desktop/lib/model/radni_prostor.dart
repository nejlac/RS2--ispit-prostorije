import 'package:json_annotation/json_annotation.dart';


part 'radni_prostor.g.dart';
@JsonSerializable()
class RadniProstor {
  final int id;
  final String oznaka;
  final int kapacitet;
  final bool aktivna;

RadniProstor(this.id, this.oznaka, this.kapacitet, this.aktivna);

factory RadniProstor.fromJson(Map<String, dynamic> json) => _$RadniProstorFromJson(json);
Map<String,dynamic>toJson()=>_$RadniProstorToJson(this);
}