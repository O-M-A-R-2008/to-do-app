import 'dart:convert';

class Todoo{
  final String username;
  final String password;


  Todoo({
    required this.username,
    required this.password,

  });

  factory Todoo.fromjson(Map<String,dynamic> json){
    return Todoo(
        username: json['username'],
      password: json['password'],
    );
  }

  Map<String,dynamic> toJson(){
    return{

      'username': username,
      'description':password
    };
  }



}

