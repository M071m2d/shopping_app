import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shopping_app/widget/cardpage.dart';
import 'package:shopping_app/globalevaariable.dart';
import 'package:shopping_app/widget/product_details.dart';
class ProductList extends StatefulWidget {
  const ProductList({super.key});

  @override
  State<ProductList> createState() => _ProductListState();
}

List <String> filters =const [ 'all' , 'addidas' , 'Nike' , 'Bato' ];

class _ProductListState extends State<ProductList> {
   int selectedpage=0;
  int currentpage=0;
  
  var selectedfilter=filters[0];
  @override
  Widget build(BuildContext context) {
    final border=OutlineInputBorder(
                    borderSide: BorderSide(
                      //color: Colors.grey,
                    ),
                    borderRadius: BorderRadius.only(
                      topLeft:Radius.circular(50),
                      bottomLeft:Radius.circular(50),
                    ),
                  );

    return  SafeArea (
        child: Column(
          children: [
             Row(
              children: [
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Text('Shoes\nCollection',
                             style: GoogleFonts.lato(
                fontWeight: FontWeight.w700,
                fontSize: 30
              ),
              ),
              ),
              Expanded(child: TextField(
                decoration: InputDecoration(
                  hoverColor: Color.fromARGB(255, 255, 248, 240),
                  hintText: 'Search',
                  prefixIcon: Icon(Icons.search),
                  filled: true,
                  fillColor: Color.fromARGB(255, 255, 248, 240),
                  focusedBorder: border,
                  border: border,
                ),
           
              ))  
              ],
             ),
             SizedBox(
              height: 60,
               child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 4,
                itemBuilder: (context,index){
                  final filter=filters[index];
                  return Padding(
                    padding: const EdgeInsets.only( left: 12),
                    child: GestureDetector(
                      onTap: (){
                        selectedfilter=filter;
                        setState(() {
                        });
                      },
                       child: Chip(
                      label:Text(filter,overflow: TextOverflow.visible,),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(30)),
                      labelStyle: GoogleFonts.lato(
                        fontWeight: FontWeight.w600,
                      ),
                      padding : EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 10,
                      ),
                      backgroundColor:
                      selectedfilter==filter 
                      ? Theme.of(context).colorScheme.primary
                      :const Color.fromRGBO(245, 247, 249, 1) ,
                      ),
                    ),
                  );
                }, 
                ),
             ),
             
              Expanded(
                child: ListView.builder(
                  itemCount: products.length,
                  itemBuilder: (context , index){
                      final product=products[index];
                       return GestureDetector
                       (
                        onTap: ()
                        {
                          selectedpage=index;
                          Navigator.of(context).push(
                            MaterialPageRoute(builder: (context){
                              return ProductDetails(detail: product );
                            })
                          );
                        },
                         child: ProductCard(
                          title: product['title'] as String,
                          price: product['price'].toString() ,
                          image: product['imageUrl'] as String,
                          x: index,
                         ),
                       );
                  }  
                  ),
              ),
                

          ],
        ),
      );
  }
}