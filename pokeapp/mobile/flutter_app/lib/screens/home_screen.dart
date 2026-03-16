
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Pokemon Card Vault")),
      body: Column(
        children: [
          Text("Welcome Trainer"),
          ElevatedButton(
            child: Text("Scan Card"),
            onPressed: () {},
          ),
          ElevatedButton(
            child: Text("Browse Sets"),
            onPressed: () {},
          )
        ],
      ),
    );
  }
}
