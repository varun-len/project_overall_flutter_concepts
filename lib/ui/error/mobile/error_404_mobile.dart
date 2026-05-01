import 'package:flutter/material.dart';


class Error404Mobile extends StatelessWidget {
  const Error404Mobile({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Text('404 Not Found'),
      ),
    );
  }
}

