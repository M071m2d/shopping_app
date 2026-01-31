import 'package:flutter/material.dart';
import 'package:shopping_app/pages/shoping_app_main_page.dart';
import 'package:provider/provider.dart';
import 'package:shopping_app/widget/cart_provider.dart';

void main() {
  runApp(Shopingapp());
} 
class Shopingapp extends StatelessWidget {
  const Shopingapp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context)=>CartProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
           fontFamily: 'lato',
           colorScheme: ColorScheme.fromSeed(seedColor: Color.fromRGBO(255, 206, 1, 1),primary: Color.fromRGBO(255, 206, 1, 1) )
        ) ,
        title: 'Shopping app',
        home: Mainpage(),
      ),
    );
  }
}


