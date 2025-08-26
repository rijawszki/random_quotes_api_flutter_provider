import 'package:http/http.dart' as http;
import 'package:random_quotes_api_flutter/model.dart/model.dart';

class Apiservices{
  final String baseurl="https://dummyjson.com/quotes/random";
  Future<Quote> Getquote()async{
      final response=await http.get(Uri.parse(baseurl));
      if(response.statusCode==200){
        return welcomeFromJson(response.body);
    }
    else{
      throw Exception("Failed ${response.statusCode}");
    } 
  }

}