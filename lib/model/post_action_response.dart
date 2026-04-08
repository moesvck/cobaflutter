import 'dart:convert';
import 'post.dart';

class PostActionResponse {
  final bool? success;
  final String? message;
  final List<Post>? data;

  PostActionResponse({this.success, this.message, this.data});

  factory PostActionResponse.fromJson(String str) =>
      PostActionResponse.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory PostActionResponse.fromMap(Map<String, dynamic> json) =>
      PostActionResponse(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<Post>.from(json["data"]!.map((x) => Post.fromMap(x))),
      );

  Map<String, dynamic> toMap() => {
    "success": success,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toMap())),
  };
}
