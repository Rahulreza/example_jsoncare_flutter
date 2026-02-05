import 'package:jsoncare_flutter/json_care.dart';

class Post {
  final int? userId;
  final int? id;
  final String? title;
  final String? body;

  Post({this.userId, this.id, this.title, this.body});

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      userId: JsonCare.intVal(json['userId']),
      id: JsonCare.intVal(json['id']),
      title: JsonCare.string(json['title']),
      body: JsonCare.string(json['body']),
    );
  }

  Map<String, dynamic> toJson() {
    return {'userId': userId, 'id': id, 'title': title, 'body': body};
  }
}
