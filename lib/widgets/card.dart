  import 'package:final_project/service/token.dart';
  import 'package:flutter/cupertino.dart';
  import 'package:flutter/material.dart';
  import 'package:final_project/models/model.dart';

  class Card extends StatefulWidget {
    final Todo info;
    final VoidCallback del;
    final VoidCallback edit;


    const Card({
      required this.info,
      required this.del,
      required this.edit,
    });


    @override
    State<Card> createState() => _CardState();

  }


  class _CardState extends State<Card> {
    late TextEditingController edittitlecontroller;
    late TextEditingController editdescriptioncontroller;
    final _postservice = Token();
    late Future<List<Todo>> _postfuture;

    @override
    void initState() {
      super.initState();
      edittitlecontroller = TextEditingController(text: widget.info.title);
      editdescriptioncontroller = TextEditingController(text: widget.info.description);
    }


    @override
    Widget build(BuildContext context) {
      return Container(
        width: double.infinity,
        margin: const EdgeInsets.symmetric(horizontal: 2, vertical: 1),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Color(0xFF2E3C50),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Text(
                  widget.info.title,
                  style: TextStyle(
                    color: Color(0xFFECEFF1),
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ],
            ),
            SizedBox(height: 15),
            Row(
              children: [
                SizedBox(width: 13),
                Text(
                  widget.info.description,
                  style: TextStyle(color: Color(0xFFECEFF1)),
                )
              ],
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  onPressed: () {
                    widget.del();

                  }

                  ,
                  icon: Icon(CupertinoIcons.checkmark_alt_circle_fill, color: Color(0xFF90A4AE)),
                ),
                SizedBox(width: 9),
                Row(mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    IconButton(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) {
                            return AlertDialog(
                              backgroundColor: Color(0xFF1B263B),
                              title: Text('edit task', style: TextStyle(color: Color(0xFFECEFF1))),
                              content: SizedBox(
                                width: double.maxFinite,
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    TextField(
                                      style: TextStyle(color: Color(0xFFECEFF1)),
                                      controller: edittitlecontroller,
                                      decoration: InputDecoration(
                                        label: Text('task title', style: TextStyle(color: Color(0xFFECEFF1))),
                                      ),
                                    ),
                                    SizedBox(height: 30),
                                    TextField(
                                      style: TextStyle(color: Color(0xFFECEFF1)),
                                      controller: editdescriptioncontroller,
                                      decoration: InputDecoration(
                                        label: Text('task description', style: TextStyle(color: Color(0xFFECEFF1))),
                                      ),
                                    ),
                                    SizedBox(height: 20),
                                    TextButton(
                                      onPressed: () async {
                                        try{
                                          final postseervice = Token();
                                          final response = Todo(
                                            title: edittitlecontroller.text,
                                            description: editdescriptioncontroller.text,
                                            id: widget.info.id,
                                          );
                                          await postseervice.editpost(response);
                                          Navigator.pop(context);
                                          widget.edit();

                                        }catch(e){
                                          ScaffoldMessenger.of(context).showSnackBar(
                                              SnackBar(content: Text("Error editing task")));
                                        }
                                      },
                                      child: Text('Add Task', style: TextStyle(color: Color(0xFFECEFF1))),
                                    )
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      },
                      icon: Icon(Icons.edit, color: Color(0xFFB0BEC5)),
                    ),
                  ],
                )
              ],
            )
          ],
        ),
      );
    }
  }
