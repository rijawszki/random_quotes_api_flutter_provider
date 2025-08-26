import 'dart:convert';

Quote welcomeFromJson(String str) => Quote.fromJson(json.decode(str));

String welcomeToJson(Quote data) => json.encode(data.toJson());

class Quote {
  int id;
  String quote;
  String author;
  String? authorImage;

  Quote({
    required this.id,
    required this.quote,
    required this.author,
    this.authorImage,
  });

  factory Quote.fromJson(Map<String, dynamic> json) => Quote(
        id: json["id"],
        quote: json["quote"],
        author: json["author"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "quote": quote,
        "author": author,
        "authorImage": authorImage,
      };
}
