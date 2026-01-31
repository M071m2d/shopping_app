

import 'package:flutter/material.dart';

class CartProvider extends ChangeNotifier{
    final List <Map<String,dynamic>>cart=[];

    void addtolist(Map<String,dynamic> item){
       cart.add(item);
       notifyListeners();
    }
 
    void removefromlist(Map<String,dynamic> item){
      cart.remove(item);
      notifyListeners();
    }

}