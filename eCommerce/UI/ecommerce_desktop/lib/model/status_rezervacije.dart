import 'package:json_annotation/json_annotation.dart';

enum StatusRezervacije {
  @JsonValue(0)
   NaCekanju,
   @JsonValue(1)
 Odbijena,
 @JsonValue(2)
 Prihvacena 
}