import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyApp(name: "Teknik Informatika", year: 2026),
    ),
  );
}

class MyApp extends StatelessWidget {
  final String name;
  final int year;

  const MyApp({super.key, required this.name, required this.year});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pertemuan 4"),
        backgroundColor: Colors.green,
      ),
      body: NumberScreen(),
    );
  }
}

class NumberScreen extends StatefulWidget {
  @override
  _NumberScreenState createState() => _NumberScreenState();
}

class _NumberScreenState extends State<NumberScreen> {
  String name = 'Gelas Putih';
  String photo = 'https://picsum.photos/id/30/367/267';
  String harga = 'Rp. 10000';
  String total = 'Rp. 10000';
  int number = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Card(
            child: Padding(
              padding: EdgeInsets.all(10),
              child: Row(
                children: [
                  Expanded(
                    flex: 20,
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          name,
                          style: TextStyle(fontWeight: .bold, fontSize: 16),
                        ),
                        Image.network(
                          photo,
                          width: 100,
                          height: 100,
                          fit: BoxFit.cover,
                        ),
                        Text(
                          harga,
                          style: TextStyle(fontWeight: .bold, fontSize: 16),
                        ),
                        Text(
                          'Jumlah: $total',
                          style: TextStyle(fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Row(
                      children: [
                        IconButton(
                          icon: Icon(Icons.remove),
                          onPressed: () {
                            setState(() {
                              if (number > 0) {
                                number--;
                                total = 'Rp. ${number * 10000}';
                              }
                            });
                          },
                        ),
                        Text(number.toString()),
                        IconButton(
                          icon: Icon(Icons.add),
                          onPressed: () {
                            setState(() {
                              number++;
                              total = 'Rp. ${number * 10000}';
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
