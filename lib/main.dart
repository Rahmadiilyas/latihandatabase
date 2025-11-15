import 'package:flutter/material.dart';
import 'package:latihandbb/halamaproduk.dart';
void main(){
  runApp(myapp());
}
class myapp extends StatelessWidget {
  const myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Aplikasi Produk",
      home: HalamanProduk(),
    );
  }
}