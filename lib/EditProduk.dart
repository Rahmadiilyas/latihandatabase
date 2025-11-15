import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:latihandbb/halamaproduk.dart';

class EditProduk extends StatefulWidget {
  final Map ListData;
  const EditProduk({super.key, required this.ListData});

  @override
  State<EditProduk> createState() => _EditProdukState();
}

class _EditProdukState extends State<EditProduk> {
  final formkey = GlobalKey<FormState>();
  TextEditingController nama_produk = TextEditingController();
  TextEditingController harga_produk = TextEditingController();
  TextEditingController id_produk = TextEditingController();

  Future ubah() async {
    try {
      final respon = await http.post(
        Uri.parse("http://192.168.100.171/api_produk/ubah.php"),
        body: {
          "nama_produk": nama_produk.text,
          "harga_produk": harga_produk.text,
          "id_produk": id_produk.text,
        },
      );
      if (respon.statusCode == 200) {
        return true;
      }
      return false;
    } catch (e) {
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    id_produk.text = widget.ListData['id_produk'];
    nama_produk.text = widget.ListData['nama_produk'];
    harga_produk.text = widget.ListData['harga_produk'];
    return Scaffold(
      appBar: AppBar(
        title: Text("Tambah produk"),
        backgroundColor: Colors.amber,
      ),
      body: Form(
        key: formkey,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(child: Column(children: [
            TextFormField(
              controller: nama_produk,
              decoration: InputDecoration(
                hintText: "Nama Produk",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                )
              ),
              validator: (value) {
                if(value!.isEmpty){
                  return "Nama Tidak Boleh Kosong";
                }
              },
          
            ),
            SizedBox(height: 10,),
             TextFormField(
              controller: harga_produk,
              decoration: InputDecoration(
                hintText: "Harga Produk",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                )
              ),
              validator: (value) {
                if(value!.isEmpty){
                  return "Harga Tidak Boleh Kosong";
                }
              },
          
            ),
              SizedBox(height: 10,),
            ElevatedButton(onPressed: (){
             if(formkey.currentState!.validate()){
                ubah().then((value) {
                  if(value){
                  final snacbar = SnackBar(content: Text("Data Berhasil Diubah"));
                  ScaffoldMessenger.of(context).showSnackBar(snacbar);
                  }else{
                    final snacbar = SnackBar(content: Text("Data Gagal Diubah"));
                  ScaffoldMessenger.of(context).showSnackBar(snacbar);
                  }
                  
                });
                Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: ((context)=>HalamanProduk())),
                (route)=>false);
                
                
             }
            }, child: Text("Ubah"))
            ],
          )),
        ),
      ),
    );
  }
}
