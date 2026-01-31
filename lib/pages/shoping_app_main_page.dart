import 'package:flutter/material.dart';
import 'package:shopping_app/pages/cart_page.dart';
import 'package:shopping_app/pages/product_list.dart';

class Mainpage extends StatefulWidget {
  const Mainpage({super.key});
  @override
  State<Mainpage> createState() => _MainpageState();
}

class _MainpageState extends State<Mainpage> {
  
  List<Widget> pages=[
     ProductList(),
     CartPage(),
  ];
  int currentpage=0;

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: IndexedStack(
        index: currentpage ,
        children: pages,
      ) ,
      bottomNavigationBar: BottomNavigationBar(
        onTap: (value){
          currentpage=value;
          setState(() {
            currentpage=value;
          });
        },
        selectedFontSize: 0,
        unselectedFontSize: 0,
        currentIndex: currentpage,
        items: const [
          BottomNavigationBarItem(
            label: '',
            icon: Icon(Icons.home,size: 30,)
            ),
          BottomNavigationBarItem(
            label: '',
            icon: Icon(Icons.shopping_cart,size: 30,),
            ),  
         
      ]),
    );
  }
}