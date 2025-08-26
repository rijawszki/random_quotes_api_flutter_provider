import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:random_quotes_api_flutter/model.dart/model.dart';

class Apiservices {
  final String baseurl = "https://dummyjson.com/quotes/random";

  Future<Quote> Getquote() async {
    final response = await http.get(Uri.parse(baseurl));
    if (response.statusCode == 200) {
      final quote = welcomeFromJson(response.body);
      String? authorImage = await fetchAuthorImage(quote.author);
      return Quote(
        id: quote.id,
        quote: quote.quote,
        author: quote.author,
        authorImage: authorImage,
      );
    } else {
      throw Exception("Failed ${response.statusCode}");
    }
  }

  Future<String?> fetchAuthorImage(String author) async {
    final url = Uri.parse(
        "https://en.wikipedia.org/api/rest_v1/page/summary/${Uri.encodeComponent(author)}");
    final res = await http.get(url);
    if (res.statusCode == 200) {
      final body = jsonDecode(res.body);
      if (body['thumbnail'] != null) {
        return body['thumbnail']['source'];
      }
    }
    return null;
  }
}
