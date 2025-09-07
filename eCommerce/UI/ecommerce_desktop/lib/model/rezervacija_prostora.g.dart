// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rezervacija_prostora.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RezervacijaProstora _$RezervacijaProstoraFromJson(Map<String, dynamic> json) =>
    RezervacijaProstora(
      (json['id'] as num).toInt(),
      (json['radniProstorId'] as num).toInt(),
      json['radniProstor'] == null
          ? null
          : RadniProstor.fromJson(json['radniProstor'] as Map<String, dynamic>),
      (json['korisnikId'] as num).toInt(),
      json['korisnik'] == null
          ? null
          : User.fromJson(json['korisnik'] as Map<String, dynamic>),
      DateTime.parse(json['pocetakRezervacije'] as String),
      (json['trajanjeRezervacije'] as num).toInt(),
      json['napomena'] as String?,
      $enumDecode(_$StatusRezervacijeEnumMap, json['status']),
    );

Map<String, dynamic> _$RezervacijaProstoraToJson(
        RezervacijaProstora instance) =>
    <String, dynamic>{
      'id': instance.id,
      'radniProstorId': instance.radniProstorId,
      'radniProstor': instance.radniProstor,
      'korisnikId': instance.korisnikId,
      'korisnik': instance.korisnik,
      'pocetakRezervacije': instance.pocetakRezervacije.toIso8601String(),
      'trajanjeRezervacije': instance.trajanjeRezervacije,
      'napomena': instance.napomena,
      'status': _$StatusRezervacijeEnumMap[instance.status]!,
    };

const _$StatusRezervacijeEnumMap = {
  StatusRezervacije.NaCekanju: 0,
  StatusRezervacije.Odbijena: 1,
  StatusRezervacije.Prihvacena: 2,
};
