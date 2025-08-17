import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:final_project/screens/login.dart';
import 'package:final_project/service/token.dart';
import 'package:final_project/screens/display.dart';
class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _LoginState();
}

final usercont = TextEditingController();
final passcont = TextEditingController();
final petnamecont = TextEditingController();
final addresscont = TextEditingController();


class _LoginState extends State<Signup> {
  void initState() {
    super.initState();
    usercont.clear();
    passcont.clear();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(body:
    Padding(
      padding: const EdgeInsets.all(16.0),
      child: Center(child:SingleChildScrollView(
        child: Column(
          children: [
            Row(mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('To-Do App',
                  style: TextStyle(
                    fontSize: 50,
                    fontWeight: FontWeight.bold,
                      color: Color(0xFFB0BEC5)
                  ),),
              ],),
            SizedBox(height: 20,),
            Image.asset('images/login.png',height: 200,
              errorBuilder: (context, error, stackTrace) {
                return const Text("Image failed to load");
              },
            ),
            TextField(
              style: TextStyle(color: Color(0xFFECEFF1)),
              controller: usercont,
              decoration:
            InputDecoration(label: Text('enter you username',style:
            TextStyle(fontWeight: FontWeight.bold,color: Color(0xFFB0BEC5))
              ,)),),


            SizedBox(height: 30,),
            TextField(
              style: TextStyle(color: Color(0xFFECEFF1)),
              controller:passcont ,
              decoration:
            InputDecoration(label: Text('enter you password',
              style: TextStyle(fontWeight: FontWeight.bold,color: Color(0xFFB0BEC5)),)),
            ),


            Row(
              children: [
                Column( crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('make sure the password contains!',style: TextStyle(fontWeight: FontWeight.bold,color: Colors.black45),),
                    Text('more than 8 characters',style: TextStyle(color: Colors.grey),),
                    Text('at least one uppercase character',style: TextStyle(color: Colors.grey)),
                    Text('at least one number',style: TextStyle(color: Colors.grey)),
                    Text('at least one special character (!,@,#,eg.)',style: TextStyle(color: Colors.grey))
                  ],
                ),
              ],
            ),

            SizedBox(height: 60,),
            SizedBox(
              height: 30,
              width: 80,
              child: MaterialButton(onPressed:
                  () async{
              try{
                final token = Token();
                print("username: ${usercont.text}");
                print("password: ${passcont.text}");

                token.signup(usercont.text, passcont.text,petnamecont.text,addresscont.text);

                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => Login(),));

              }catch(error){
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("there is an err in creating account")),
                );
              }


              },
                child: Text('sign up',style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFB0BEC5)),),
              ),

            ),
          ],
        ),
      ),),
    )
      ,backgroundColor: Color(0xFF0D1B2A),);
  }
}
