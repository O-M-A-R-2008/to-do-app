import 'dart:convert';
import 'package:final_project/models/auth.dart';
import 'package:final_project/models/pdata.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../models/model.dart';


class Token {
  final http.Client client;

  Token({http.Client? client})
      : client = client ?? http.Client();

  ////////////////// auth system ////////////////////

 Future<Map<String, dynamic>> login(String username, String password) async{
   final response = await client.post(Uri.parse('https://todo.hemex.ai/api/auth/signin'),
     headers: {"Content-Type":"application/json"},
     body: json.encode({
       "username": username,
       "password": password
     }
     )
   );if (response.statusCode >= 200 && response.statusCode < 300) {
     final SharedPreferences prefs = await SharedPreferences.getInstance();
     final dbody = json.decode(response.body);

     await prefs.remove('usertoken');
     await prefs.setString("usertoken", dbody["accessToken"]);
     if (dbody["user"] != null && dbody["user"] is Map) {
       await prefs.setString('userdata', json.encode(dbody["user"]));
       print("Saved user data: ${dbody["user"]}");
       print(dbody);

     } else {
       print("No valid user data in response");
     }

     return dbody;

   } else{
     return {"error": "Login failed", "statusCode": response.statusCode};
   }
 }


  Future<profdata> getuser() async{
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final token =await prefs.getString('usertoken');

    final response = await client.get(Uri.parse("https://todo.hemex.ai/api/user"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
    );
    if (response.statusCode >= 200 && response.statusCode < 300) {
      final Map<String, dynamic> data = json.decode(response.body);
      print(data.toString());
      return profdata.fromjson(data);

    } else {
      throw Exception("There was an error in getting post: ${response.statusCode}");
    }
  }


  Future<void> edituser(profdata user) async{
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final token =await prefs.getString('usertoken');

    final response = await client.patch(Uri.parse("https://todo.hemex.ai/api/user"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },body: json.encode(user.toJson())
    );
    if (response.statusCode >= 200 && response.statusCode < 300) {
      print('success editing');
    } else {
      throw Exception("There was an error in editing post: ${response.statusCode}");
    }
  }


  Future<void> deleteuser() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    bool removedtoken = await prefs.remove('usertoken');

    if (removedtoken) {
print('success removing user');
    }else{
      print('Failed to remove some local user data');
    }
  }



  Future<void> deleteuserpermenant() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final user = prefs.getString('usertoken');
    final data = prefs.getString('userdata');
    bool removedtoken = await prefs.remove('usertoken');
    bool removeddata = await prefs.remove('userdata');

    if (removeddata && removedtoken) {
      print('success deleting user');
    }else{
      print('Failed to remove user');
    }
  }



 Future<void> signup(String username , String password , String petName , String address) async{
   final response = await client.post(Uri.parse('https://todo.hemex.ai/api/auth/signup'),
     headers: {"Content-Type":"application/json"},
       body: json.encode({
         "username": username,
         "password": password,
       }
       )
   );if (response.statusCode >= 200 && response.statusCode < 300) {
     final SharedPreferences prefs = await SharedPreferences.getInstance();
     await prefs.remove('usertoken');
     await prefs.remove('userdata');
     final Map<String, dynamic> data = json.decode(response.body);
     await prefs.setString("usertoken", data["accessToken"]);
    final gg = await prefs.setString('userdata', json.encode(data["user"]));
     await prefs.setString('petName', petName);
     await prefs.setString('address', address);

     print('sign up success. Token: ${response.body}');

   } else{
     print('there is a problem in signing up');
   }
 }



  Future<Map<String, String>> extradata() async{
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return {
      'petName': prefs.getString('petName') ?? '',
      'address': prefs.getString('address') ?? '',
    };
  }






  ////////////////////////////////// data ///////////////////////////////////

Future<List<Todo>> getpost() async{
  final SharedPreferences prefs = await SharedPreferences.getInstance();
final token =await prefs.getString('usertoken');

  final response = await client.get(Uri.parse("https://todo.hemex.ai/api/todo"),
    headers: {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    },
  );
  if (response.statusCode >= 200 && response.statusCode < 300) {
    final List<dynamic> data = json.decode(response.body);
    print(data.toString());
    return data.map((json) => Todo.fromjson(json)).toList();

  } else {
    throw Exception("There was an error in getting post: ${response.statusCode}");
  }
}



  Future<void> deletepost(int id) async{
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final token =await prefs.getString('usertoken');

    final response = await client.delete(Uri.parse("https://todo.hemex.ai/api/todo/$id"),
      headers: {
        "Authorization": "Bearer $token",
      },
    );
    if (response.statusCode >= 200 && response.statusCode < 300) {
    print('done deleteing');

    } else {
      throw Exception("There was an error in deleting post: ${response.statusCode}");
    }
  }



    Future<void> editpost(Todo post) async{
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final token =await prefs.getString('usertoken');

      final response = await client.patch(Uri.parse("https://todo.hemex.ai/api/todo/${post.id}"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },body: json.encode(post.toJson())
      );
      if (response.statusCode >= 200 && response.statusCode < 300) {
        print('success editing');
      } else {
        throw Exception("There was an error in editing post: ${response.statusCode}");
      }
    }



  Future<void> addpost(Todo post) async{
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final token =await prefs.getString('usertoken');
    print("Token: $token");
    final response = await client.post(Uri.parse("https://todo.hemex.ai/api/todo"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },body: json.encode(post.toJson())
    );
    if (response.statusCode >= 200 && response.statusCode < 300) {
      print('sucess');
    } else {
      throw Exception("There was an error in adding post: ${response.statusCode}");
    }
  }




}





