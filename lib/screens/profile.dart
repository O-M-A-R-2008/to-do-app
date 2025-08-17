import 'package:final_project/screens/login.dart';
import 'package:flutter/material.dart';
import 'package:final_project/models/pdata.dart';
import '../service/token.dart';

class Profile extends StatefulWidget {
  final profdata info;
  

  const Profile({
    required this.info
});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  final _postservice = Token();
  late Future<profdata> _datafuture;
  late TextEditingController editaddress;
  late TextEditingController editpetname;




  @override
  void initState() {
    super.initState();

    _datafuture = _postservice.getuser();
    editaddress = TextEditingController(text: widget.info.address);
    editpetname = TextEditingController(text: widget.info.petName);
  }
  void _refreshTasks() {
    setState(() {
      _datafuture = _postservice.getuser();
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('user info',style: TextStyle(color: Colors.teal),)
        ,backgroundColor:Color(0xFF2D3E50),),
      backgroundColor:  Color(0xFF1B263B),
      body:Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          Row(mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.account_circle_rounded,
                color: Colors.teal,size: 125,)
            ],
          ),
          Expanded(child: FutureBuilder(future: _datafuture,
              builder: (context, snapshot){
    if(snapshot.hasError){
    return Text('there is an err in getting data (display)');
    }if(snapshot.connectionState == ConnectionState.waiting){
    return CircularProgressIndicator();
    }if(snapshot.connectionState == ConnectionState.done){
      final userData = snapshot.data;
     return Column(
        children: [
          SizedBox(height: 20,),
          Row(
            children: [
              Text('id: ',
                style: TextStyle(
                    fontSize: 20,
                    color: Color(0xFFECEFF1)
                ),),
              Text(userData!.id,
                style: TextStyle(
                    fontSize: 20,
                    color: Color(0xFFECEFF1)
                ),),
            ],
          ),
          SizedBox(height: 30,),

          Row(
            children: [
              Text('pet name: ',
                style: TextStyle(
                    fontSize: 20,
                    color: Color(0xFFECEFF1)
                ),),
              Text(userData.petName,
                style: TextStyle(
                    fontSize: 20,
                    color: Color(0xFFECEFF1)
                ),),
            ],
          ),
          SizedBox(height: 30,),
          Row(
            children: [
              Text('address: ',
                style: TextStyle(
                    fontSize: 20,
                    color: Color(0xFFECEFF1)
                ),),
              Text(userData.address,
                style: TextStyle(
                    fontSize: 20,
                    color: Color(0xFFECEFF1)
                ),),
            ],
          ),
          SizedBox(height: 30,),

          Row(mainAxisAlignment: MainAxisAlignment.center,
            children: [

              IconButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        backgroundColor: Color(0xFF1B263B),
                        title: Text('edit user info', style: TextStyle(color: Color(0xFFECEFF1))),
                        content: SizedBox(
                          width: double.maxFinite,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              TextField(
                                style: TextStyle(color: Color(0xFFECEFF1)),
                                controller: editaddress,
                                decoration: InputDecoration(
                                  label: Text('address', style: TextStyle(color: Color(0xFFECEFF1))),
                                ),
                              ),SizedBox(height: 20,),
                              TextField(
                                style: TextStyle(color: Color(0xFFECEFF1)),
                                controller: editpetname,
                                decoration: InputDecoration(
                                  label: Text('pet name', style: TextStyle(color: Color(0xFFECEFF1))),
                                ),
                              ),

                              SizedBox(height: 30),
                              TextButton(
                                onPressed: () async {
                                  final postseervice = Token();
                                  final useredited = profdata(
                                    address: editaddress.text,
                                    id: widget.info.id,
                                    petName: editpetname.text
                                  );

                                  await postseervice.edituser(useredited);
                                  Navigator.pop(context);
                                  _refreshTasks();
                                },
                                child: Text('update user info', style: TextStyle(color: Color(0xFFECEFF1))),
                              )
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
                icon: Icon(Icons.edit, color: Color(0xFFB0BEC5)),
              )

            ],),
          Row(mainAxisAlignment: MainAxisAlignment.center,
            children: [
            SizedBox(height: 40,),
            Text('change theme', style: TextStyle(fontSize: 20, color: Color(0xFFECEFF1)),)
          ],),
          SizedBox( height: 30,),
          Row(mainAxisAlignment: MainAxisAlignment.center,
            children: [
            MaterialButton(onPressed: () async {
                  try{
                    final token= Token();
                   final response = token.deleteuser();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("done logging out user")),
                    );
                   await Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Login(),));
                  }catch(e) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("there is err in logging out user")),
                    );
                  }
            },
            child: Text('logout',style: TextStyle(fontWeight: FontWeight.bold,color: Color(0xFFB0BEC5))),
            )
          ],),

          SizedBox( height: 30,),
          Row(mainAxisAlignment: MainAxisAlignment.center,
            children: [
              MaterialButton(onPressed: () async {
                try{
                  final token= Token();
                  final response = token.deleteuserpermenant();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("done deleting user")),
                  );
                }catch(e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("there is err in deleting user")),
                  );
                }
              },
                child: Text('delete user',style: TextStyle(fontWeight: FontWeight.bold,color: Color(0xFFB0BEC5))),
              )
            ],)

        ],
      );
    }return SizedBox();
              },
          )
          )





          ],),
      ) ,
    );
  }
}
