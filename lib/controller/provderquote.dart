import 'package:flutter/widgets.dart';
import 'package:random_quotes_api_flutter/model.dart/model.dart';
import 'package:random_quotes_api_flutter/service.dart/servce.dart';

class quoteprovider extends ChangeNotifier {
  final Apiservices _quoteservices = Apiservices();

  Quote? _quote;
  Quote? _prevQuote;
  Quote? get fetchquote => _quote;
  Quote? get prevQuote => _prevQuote;

  bool _isloding = false;
  bool get isloding => _isloding;

  String? _error;
  String? get error => _error;

  Future<void> Getquotee() async {
    _isloding = true;
    notifyListeners();
    try {
      if (_quote != null) {
        _prevQuote = _quote;
      }
      _quote = await _quoteservices.Getquote();
    } catch (e) {
      _error = e.toString();
      _quote = null;
    }
    _isloding = false;
    notifyListeners();
  }

  void showPreviousQuote() {
    if (_prevQuote != null) {
      final temp = _quote;
      _quote = _prevQuote;
      _prevQuote = temp;
      notifyListeners();
    }
  }

  bool get hasPreviousQuote => _prevQuote != null;
}
