import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:final_project/screens/signup.dart';
import 'package:final_project/screens/display.dart';
import 'package:final_project/service/token.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}
final usercontroler =TextEditingController();
final passwordcontroler = TextEditingController();


class _LoginState extends State<Login> {
  @override
  void initState() {
    super.initState();
    usercontroler.clear();
    passwordcontroler.clear();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(body:
      Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(child:
        SingleChildScrollView(
          child: Column(
            children: [
              Row(mainAxisAlignment: MainAxisAlignment.center,
                children: [
                Text('To-Do App',
                style: TextStyle(
                  fontSize: 50,
                  color: Color(0xFFB0BEC5),
                  fontWeight: FontWeight.bold,

                ),),
              ],),
              SizedBox(height: 20,),
              Image.asset('images/login.png',height: 200,
                errorBuilder: (context, error, stackTrace) {
                  return const Text("Image failed to load");
                },
              ),
              TextField(controller:usercontroler ,
                style: TextStyle(color: Color(0xFFECEFF1)),
                decoration:
                InputDecoration(label: Text('enter you username',style:
                  TextStyle(fontWeight: FontWeight.bold,color: Color(0xFFB0BEC5))
                  ,)),),
              SizedBox(height: 30,),


              TextField(controller: passwordcontroler,
                style: TextStyle(color: Color(0xFFECEFF1)),
                decoration:
              InputDecoration(label: Text('enter you password',
              style: TextStyle(fontWeight: FontWeight.bold,color: Color(0xFFB0BEC5)),)),
                ),
              SizedBox(height: 60,),
                  SizedBox(
                    height: 30,
                    width: 80,
                    child: MaterialButton(onPressed:
                    () async{
                     try{
                       final token= Token();
                      final result = await token.login(usercontroler.text, passwordcontroler.text);
                      if(result.containsKey('accessToken')){
                       Navigator.push(context,
                           MaterialPageRoute(builder: (context) => Display(),));}
                      else{
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("there is an err in loging in, check ur email and password")),
                        );
                      }
                     }catch(error){
          print('there is an err in loging in');
                     }



                    },
                      child: Text('sign in',style: TextStyle(fontWeight: FontWeight.bold,color: Color(0xFFB0BEC5))),
                    ),

                  ),
              SizedBox(height: 200,),
              Row(mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("don't have an account, ",
                  style: TextStyle(fontSize: 18,color: Color(0xFFB0BEC5)),),
                  InkWell(child: Text('creat one!',
                      style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold,color: Color(0xFFB0BEC5))),
                  onTap: () {
                    Navigator.push(context,
                    MaterialPageRoute(builder: (context) => Signup(),));
                  },
                  )
                ],
              )
            ],
          ),
        ),),
      )
      ,backgroundColor: Color(0xFF0D1B2A),);
  }
}
