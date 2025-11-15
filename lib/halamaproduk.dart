import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:latihandbb/EditProduk.dart';
import 'package:latihandbb/TambahProduk.dart';

class HalamanProduk extends StatefulWidget {
  const HalamanProduk({super.key});

  @override
  State<HalamanProduk> createState() => _HalamanProdukState();
}

class _HalamanProdukState extends State<HalamanProduk> {
  List listdata = [];
  bool loading = true;

  Future getdata() async {
    try {
      final respon = await http.get(
        Uri.parse("http://192.168.100.171/api_produk/read.php"),
      );
      if (respon.statusCode == 200) {
        setState(() {
          final data = jsonDecode(respon.body);
          listdata = data;
          loading = false;
        });
      }
    } catch (e) {
      print(e);
    }
  }
 Future hapus(String id) async {
    try {
      final respon = await http.post(
        Uri.parse("http://192.168.100.171/api_produk/delete.php"),
        body: {
          'id_produk': id,
        }
      );
      if (respon.statusCode == 200) {
       return true;
      }
      return false;
    } catch (e) {
      print(e);
    }
  }
  void initState() {
    super.initState();
    getdata();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Aplikasi Produk"),
        backgroundColor: Colors.amber,
      ),
      body: loading
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: listdata.length,
              itemBuilder: (context, index) {
                return Card(
                  child: ListTile(
                    title: Text(listdata[index]["nama_produk"]),
                    subtitle: Text(listdata[index]["harga_produk"]),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(onPressed: (){
                           Navigator.push(context, MaterialPageRoute(builder: (context)=>EditProduk(
                            ListData: {
                              'id_produk': listdata[index]['id_produk'],
                              'nama_produk': listdata[index]['nama_produk'],
                              'harga_produk': listdata[index]['harga_produk'],
                        
                            },
                           )));
                        }, icon: Icon(Icons.edit)),
                        IconButton(onPressed: (){
                          showDialog(
                            barrierDismissible: false,
                            context: context, builder: ((context){
                            return AlertDialog(
                              
                              content: Text("Hapus Data Ini?"),
                              actions: [
                                ElevatedButton(onPressed: (){
                                  hapus(listdata[index]['id_produk']).then((value){
                                    Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: ((context)=>HalamanProduk())), 
                                    (route)=>false);
                                  });
                                }, child: Text("Hapus")),
                                ElevatedButton(onPressed: (){
                                    Navigator.of(context).pop();
                                }, child: Text("Batal")),
                              ],
                            );
                          }));
                        }, icon: Icon(Icons.delete))
                      ],
                    ),
                  ),
                );
              },
            ),
           floatingActionButton: FloatingActionButton(
            child: Text("+",style: TextStyle(fontSize: 24),),
            onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>TambahProduk()));
           }),
    );
  }
}
