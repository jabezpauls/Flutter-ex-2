import 'package:flutter/material.dart';
void main() {
  runApp(MyApp());}
class Product{
  String name;
  double price;
  String timing;
  Product({required this.name, required this.price, required this.timing});}
class MyApp extends StatelessWidget {
    MyApp({super.key});
  final List<Product> productList=[
    Product(name: "Cardiologist", price: 2000, timing: "10:00 - 11:00"),
    Product(name: "Pediatrician", price: 2500, timing: "12:00 - 13:00"),
    Product(name: "Orthopedist", price: 1500, timing: "15:00 - 16:15"),
    Product(name: "Dentist", price: 1000, timing: "17:00 - 18:30"),
    Product(name: "Neurologist", price: 10000, timing: "19:00 - 20:15")
  ];
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      title: "Doctor Appointment",
      home:Scaffold(
        appBar: AppBar(title:Text('Schedule your appointment'),backgroundColor:Color.fromARGB(255, 155, 94, 253),centerTitle: true,),
        body:ListView.builder(
          itemCount: productList.length,
          itemBuilder: (context,index){
            final product=productList[index];
            return Column(
              children: [
                SizedBox(height: 10),
                ListTile(
                  leading: CircleAvatar(
                    child:Text(product.name[0]),
                  ),
                  title: Text(product.name),
                  subtitle: Text("₹.${product.price}, Timing:${product.timing}"),
                  trailing: TextButton(
                    style:TextButton.styleFrom(
                      backgroundColor: Colors.green,foregroundColor: Colors.white
                    ),
                    onPressed: (){
                      showDialog(
                        context: context,
                        builder: (context)=>AlertDialog(
                          title:Text("Appointment Form"),
                          content: Text("${product.name} Appointment Booked!"),
                          actions:[
                            TextButton(
                              onPressed: ()=>Navigator.pop(context),
                              child: Text("OK"))
                          ],
                        )
                        );
                    },
                    child: Text("Book Now")),
                onTap:(){
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                        content: Text("${product.name} is selected"),
                        duration: Duration(seconds: 2),
                    ));},
)
              ],
            );
          },
        )
      )
    );
  }
}
