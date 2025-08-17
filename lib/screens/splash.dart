import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'login.dart';
import 'display.dart';
class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {

  @override
  void initState() {
    super.initState();
    _checktoken();
  }

  Future<void> _checktoken() async{
    final prefs = await SharedPreferences.getInstance();
    final check = prefs.getString("usertoken");

    if(check == null){
      _gologin();
      return;
    }try{
      final avilablecheck = await http.get(
          Uri.parse("https://todo.hemex.ai/api/todo/"),
          headers: {
            "Authorization": "Bearer $check",
          },
      );
      if(avilablecheck.statusCode >= 200 && avilablecheck.statusCode < 300){
        _gotodos();
      }else{
        _gologin();
      }
    }catch(e){
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error checking token")),
      );
    }
  }

    void _gologin(){
      Navigator.pushReplacement(context,
          MaterialPageRoute(builder:
              (context) => Login(),)
      );
    }

    void _gotodos(){
      Navigator.pushReplacement(context,
          MaterialPageRoute(builder:
              (context) => Display(),)
      );
    }


    @override
  Widget build(BuildContext context) {
    return Scaffold(body:
      Center(child:
      Column(
        children: [ Text('To-Do app',
          style: TextStyle(
              fontSize: 50,
              fontWeight: FontWeight.bold,
              color: Color(0xFFB0BEC5)
          ),),
          CircularProgressIndicator(),
        ],
      ),)
      ,backgroundColor: Color(0xFF0D1B2A)
      );
  }
}
