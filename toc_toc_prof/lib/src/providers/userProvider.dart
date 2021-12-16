import 'package:flutter/cupertino.dart';
import 'package:toc_toc_prof/src/models/professional.dart';

class ProviderUser with ChangeNotifier{
  Professional? _professional;

  Professional? get professional{
    return _professional;
  }

  set professional (Professional? professional){
    this._professional = professional;
    notifyListeners();

  }
}