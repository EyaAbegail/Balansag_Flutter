import 'package:flutter/material.dart';

void main() {
  runApp(DressApp());
}

class DressApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Dress Manager',
      theme: ThemeData(primarySwatch: Colors.pink),
      home: DressListScreen(),
    );
  }
}

class DressListScreen extends StatefulWidget {
  @override
  _DressListScreenState createState() => _DressListScreenState();
}

class _DressListScreenState extends State<DressListScreen> {
  final List<String> dresses = [
    'Summer Dress',
    'Evening Gown',
    'Casual Outfit',
  ];

  void _deleteDress(String dress) {
    setState(() {
      dresses.remove(dress);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dress Manager')),
      body: ListView(
        children: dresses
            .map((dress) => DressCard(dressName: dress, onDelete: _deleteDress))
            .toList(),
      ),
    );
  }
}

class DressCard extends StatelessWidget {
  final String dressName;
  final Function(String) onDelete;

  const DressCard({Key? key, required this.dressName, required this.onDelete})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.pink[50],
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        title: Text(
          dressName,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.redAccent),
          onPressed: () => onDelete(dressName),
        ),
      ),
    );
  }
}
