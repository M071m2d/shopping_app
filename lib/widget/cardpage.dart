import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProductCard extends StatelessWidget {
   
   final String title , price , image;
   final int x;


   const ProductCard({
    super.key,
    required this.title,
    required this.price,
    required this.image,
    required this.x,
   });

  @override
  Widget build(BuildContext context) {
    return Container(
      
      decoration: BoxDecoration(
        color: x%2==0 
        ? const Color.fromRGBO(216, 240, 253, 1)
        : const Color.fromRGBO(245, 247, 249, 1) , 
        borderRadius: BorderRadius.circular(15),
      ),

      margin:EdgeInsetsDirectional.only(
        top: 15,
        start: 15,
        end: 15,
      ),
      padding:EdgeInsetsDirectional.all(10),
     
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
            Text(title,
            style: GoogleFonts.lato(
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ) ,
            ),
            const SizedBox(height: 5,),
            Text(price,
              style: GoogleFonts.lato(
                fontWeight: FontWeight.w400
              ) ,
              ),
            
            const SizedBox(height: 5,), 
            Center(
              child: Image(image: AssetImage(image),
               height: 172,
               ),
            ),
        ],
      ),
    );
  }
}