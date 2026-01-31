//import 'dart:nativewrappers/_internal/vm/lib/ffi_native_type_patch.dart';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shopping_app/widget/cart_provider.dart';
import 'package:shopping_app/pages/shoping_app_main_page.dart';

class ProductDetails extends StatefulWidget {
  final Map<String,Object> detail;
  const ProductDetails({
  super.key,
  required this.detail,
  });

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  int selectedsize=0;

  void ontap(){
    if(selectedsize!=0){
      Provider.of<CartProvider>(context , listen: false)
    .addtolist(
      {
    'id':widget.detail['id'],
    'titile':widget.detail['title'],
    'price':widget.detail['price'],
    'imageUrl': widget.detail['imageUrl'],
    'company': widget.detail['company'],
    'sizes':selectedsize,
  }
    );
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text('item selected succesfully',style: GoogleFonts.lato(),)));
    }
    else{
       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text('please select a size',style: GoogleFonts.lato(),)));
    }
     }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
         title: Text('Details', style: GoogleFonts.lato(
           fontSize: 20,
           fontWeight: FontWeight.w400,
         ),),
         centerTitle: true,
         leading: Row(
          children: [
            Tooltip(
              message: 'back',
              child: IconButton(onPressed: (){
                Navigator.of(context).pop(
                  MaterialPageRoute(builder: (context){
                    return Mainpage();
                  })
                );
              }, 
              icon: Icon(Icons.arrow_back_ios),
              
              ),
            ), 
          ],
         ),
      ),
       body: SafeArea(
         child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
              Center(
                child: Text('${widget.detail['title']}',style: GoogleFonts.lato(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),),
              ),
              const Spacer(flex: 1,),
              Center(child: Image(image: AssetImage(widget.detail['imageUrl'] as String), height: 150, )),
              Spacer(flex: 2,),
              Container(
                height: 250,
                decoration: BoxDecoration(
                  color: Color.fromRGBO(245, 247 , 249 , 1),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  )
                ),
                child: Column(
                  children: [
                    Center(child: Text('\$${widget.detail['price']}', style: GoogleFonts.lato(
                      fontWeight: FontWeight.bold,
                      fontSize: 25
                    ),)),
                    const SizedBox(height: 10,),
                    SizedBox(
                      height: 50,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: (widget.detail['sizes'] as List).length,
                        itemBuilder: (context,index){
                         // int selected=(products[0]['sizes'] as List<int> )[0];
                          final int size=(widget.detail['sizes'] as List<int> )[index];
                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: GestureDetector(
                              onTap: (){
                                selectedsize=size;
                                setState(() {
                                });
                              },
                              child: Chip(label: Text('$size',overflow: TextOverflow.visible,style: GoogleFonts.lato(
                                fontSize: 10,
                                fontWeight: FontWeight.w400
                              ),),labelPadding: EdgeInsets.symmetric(vertical: 2,horizontal: 12),
                              backgroundColor: selectedsize==size 
                              ?Theme.of(context).colorScheme.primary
                              :Colors.white
                              ,
                              ),
                            ),
                          );
                        }
                        ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 20.0, right: 20),
                      child: ElevatedButton.icon(
                        onPressed: ontap,
                        style: ElevatedButton.styleFrom(
                        backgroundColor:  Theme.of(context).colorScheme.primary,
                        minimumSize:Size( 250, 50),
                      ),
                      icon: Icon(Icons.shopping_cart , color: Colors.black,),
                         label:
                         Text('Add to cart', overflow: TextOverflow.visible,
                         style: GoogleFonts.lato(                                                   
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                          fontSize: 14
                          ),),  
                      ),
                    ),

                  ],
                ),
              )
          ],
         ),
       ),
    );
  }
}