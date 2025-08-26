import 'package:flutter/widgets.dart';
import 'package:random_quotes_api_flutter/model.dart/model.dart';
import 'package:random_quotes_api_flutter/service.dart/servce.dart';

class quoteprovider extends ChangeNotifier{
  Apiservices _quoteservices=Apiservices();
  Quote? _quote;
  Quote? get fetchquote=>_quote;
  bool _isloding=false;
  bool get isloding=>_isloding;
  String? _error;
  String? get error=>_error;
  Future<void>Getquotee ()async{
    _isloding=true;
    notifyListeners();
    try{
      _quote=await _quoteservices.Getquote();
    } 
    catch(e){
      _quote=null;
    }
    _isloding=false;
    notifyListeners();
  }
}