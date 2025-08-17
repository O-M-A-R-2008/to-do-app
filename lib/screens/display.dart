import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' hide Card;
import 'package:final_project/screens/profile.dart';
import 'package:final_project/widgets/card.dart';
import 'package:final_project/models/model.dart';
import 'package:final_project/service/token.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/pdata.dart';

class Display extends StatefulWidget {
  const Display({super.key});

  @override
  State<Display> createState() => _DisplayState();
}

class _DisplayState extends State<Display> {
final _postservice = Token();
late Future<List<Todo>> _postfuture;



@override
void initState(){
  super.initState();
  SharedPreferences.getInstance().then((prefs) {
    print("stored userdata: ${prefs.getString('userdata')}");
  });
  _postfuture = _postservice.getpost();
}
void _refreshTasks() async{
  setState(() {
    _postfuture = _postservice.getpost();
  });
}
@override
  Widget build(BuildContext context) {

    final addtitlecontroller = TextEditingController();
    final adddescriptioncontroller = TextEditingController();

    return Scaffold(
       backgroundColor:  Color(0xFF1B263B),
      body:Column(children: [
      Container(
        color: Color(0xFF2D3E50),
        child: Row(
          children: [
          IconButton(onPressed: ()async {
            final userprofile = await _postservice.getuser();
            if (userprofile == null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("No user data found")),
              );
              return;
            }
            try {
              Navigator.pushReplacement(context,
                  MaterialPageRoute(builder:
                      (context) =>Profile(info: userprofile),
                  )
              );
            }
            catch (e) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Error reading user data")),
              );
            }
          },
           icon:Icon(
            Icons.account_circle_rounded,
            color: Color(0xFF319795)
            ,size: 45,)
          )],),
      ),SizedBox(height: 10,),
        Row(children: [
          Text(' Your Tasks:',style: TextStyle(
            fontSize: 25,
            color: Color(0xFF2C7A7B),
            fontWeight: FontWeight.bold
          ),)
        ],),
        SizedBox(height: 10,),



       Expanded(
         child: FutureBuilder(future: _postfuture,
           builder: (context, snapshot){
           if(snapshot.hasError){
            return Text('there is an err in getting data (display)', style: TextStyle(color: Colors.white),);
           }if(snapshot.connectionState == ConnectionState.waiting){
             return CircularProgressIndicator();
           }if(snapshot.connectionState == ConnectionState.done){
            return ListView.builder
              (itemCount: snapshot.data?.length,
                itemBuilder: (context, index) {
                final snapdata = snapshot.data![index];
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Card(info: snapdata,
                          edit: _refreshTasks,
                          del: () async {
                            try {
                              await _postservice.deletepost(snapdata.id);
                              _refreshTasks();
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text("Task marked as done ✔")),
                              );
                            } catch (e) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text("Error deleting task")),
                              );
                            }
                          },
                          ),
                      SizedBox(height: 30,)
                    ],
                  ),
                );
                },
            );
           }return Text('no posts found', style: TextStyle(color: Colors.white),);


         },),
       )

        

      ],) ,

        floatingActionButton: FloatingActionButton(child: Icon(CupertinoIcons.add_circled_solid)
          , backgroundColor:Color(0xFF319795)	  ,onPressed:(){

          showDialog(context: context, builder: (context){
            return AlertDialog(
              backgroundColor:Color(0xFF1B263B) ,
              title: Text('Add your To-Do',style: TextStyle(color: Color(0xFFECEFF1)),),
              content:
              SizedBox(
                width: double.maxFinite,
                child: Column(mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      style: TextStyle(color: Color(0xFFECEFF1)),
                      controller: addtitlecontroller,
                      decoration: InputDecoration(label: Text('task title',style: TextStyle(color: Color(0xFFECEFF1)),),),
                    ),
                    SizedBox(height: 30,),
                    TextField(
                      style: TextStyle(color: Color(0xFFECEFF1)),
                      controller: adddescriptioncontroller,
                      decoration: InputDecoration(label: Text('task description',style: TextStyle(color: Color(0xFFECEFF1)),)),
                    ),
                    SizedBox(height: 20,),
                    TextButton(onPressed:() async{
                    final response = Todo(
                        title: addtitlecontroller.text,
                        description: adddescriptioncontroller.text,
                      id: 1,
                          );
                    await _postservice.addpost(response);
                    Navigator.pop(context);
                    _refreshTasks();
                    },
                        child: Text('Add Task',style: TextStyle(color: Color(0xFFECEFF1)),))
                  ],
                ),
              ),
            );

          });

        })




    );
  }
}
