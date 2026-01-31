import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shopping_app/widget/cart_provider.dart';


class CartPage extends StatefulWidget {
  
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  
  @override
  Widget build(BuildContext context) {
  final cart=Provider.of<CartProvider>(context).cart;
    return Scaffold(
       appBar: AppBar(
        title: Text('cart',style: GoogleFonts.lato(
        ),),
        centerTitle: true,
       ),
       body: ListView.builder(
        itemCount: cart.length  ,
        itemBuilder: (context,index){
            final cartitem=cart[index];
            return ListTile(
              leading: CircleAvatar(
                backgroundImage: AssetImage(cartitem['imageUrl'] as String,),
                radius: 30,
              ),
              trailing: IconButton(
                onPressed:( 
                ){
                   showDialog(
                    //barrierDismissible: false,
                    context: context, 
                    builder:(context){
                    return AlertDialog(
                      title: Text('delete product',style: GoogleFonts.lato(
                        fontSize: 20,
                        fontWeight: FontWeight.bold
                      ),
                      ),
                      content: Text('are you sure you want to delete this product?',style: GoogleFonts.lato()),
                      actions: [
                        TextButton(onPressed: (){
                          Provider.of<CartProvider>(context,listen: false).removefromlist(cartitem);
                          Navigator.of(context).pop();
                        }, child: Text('yes',style: GoogleFonts.lato(
                          color: Colors.red,
                          fontWeight: FontWeight.bold
                        ))),
                        TextButton(onPressed: (){  
                          Navigator.of(context).pop();
                        }, child: Text('no',style: GoogleFonts.lato(
                          color: Colors.green,
                          fontWeight: FontWeight.bold
                        ),)),
                      ],
                    );
                   }
                   );
                },
                 icon: Icon(Icons.delete,color: Colors.red,),
                 ),
              title: Text(cartitem['titile'].toString(),style: GoogleFonts.lato(
                fontWeight: FontWeight.bold,
                fontSize: 16
              ),),
              subtitle: Text("size : ${cartitem['sizes'].toString()}",style: GoogleFonts.lato()),
            );
        }),    
    );
  }
}