import 'dart:convert';

class Todo{
final String title;
final String description;
final int id;

Todo({
required this.title,
required this.description,
 required this.id
});

factory Todo.fromjson(Map<String,dynamic> json){
  return Todo(
    title: json['title'],
    id: json['id'],
    description: json['description']
  );
}

Map<String,dynamic> toJson(){
return{
'title': title,
'description':description,
};

}



}

