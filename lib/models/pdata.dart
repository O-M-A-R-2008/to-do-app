import 'dart:convert';
 class profdata {
   final String petName;
   final String id;
   final String address;


   profdata({
     required this.petName,
     required this.id,
     required this.address
   });

   factory profdata.fromjson(Map<String, dynamic> json){
     return profdata(
       petName: json['petName']??'no pet name data',
       id: json['id'].toString(),
         address: json['address']??'no address data',

     );
   }

   Map<String, dynamic> toJson() {
     return {
       'petName': petName,
       'id': id,
       'address':address
     };
   }
 }


