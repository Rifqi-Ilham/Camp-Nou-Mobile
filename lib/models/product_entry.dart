// To parse this JSON data, do
//
//     final newsEntry = newsEntryFromJson(jsonString);

import 'dart:convert';

NewsEntry newsEntryFromJson(String str) => NewsEntry.fromJson(json.decode(str));

String newsEntryToJson(NewsEntry data) => json.encode(data.toJson());

class NewsEntry {
  String id;
  String name;
  int price;
  String description;
  String category;
  int stock;
  String thumbnail;
  int userId;
  String username;

  NewsEntry({
    required this.id,
    required this.name,
    required this.price,
    required this.description,
    required this.category,
    required this.stock,
    required this.thumbnail,
    required this.userId,
    required this.username,
  });

  factory NewsEntry.fromJson(Map<String, dynamic> json) => NewsEntry(
    id: json["id"] ?? "",
    name: json["name"] ?? "",
    price: json["price"] ?? 0,
    description: json["description"] ?? "",
    category: json["category"] ?? "",
    stock: json["stock"] ?? 0,
    thumbnail: json["thumbnail"] ?? "",
    userId: json["user_id"] ?? 0,
    username: json["username"] ?? "Unknown",
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "price": price,
    "description": description,
    "category": category,
    "stock": stock,
    "thumbnail": thumbnail,
    "user_id": userId,
    "username": username,
  };
}
