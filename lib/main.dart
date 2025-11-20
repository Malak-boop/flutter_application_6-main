import 'package:flutter/material.dart';
import 'package:flutter_application_6/basketball.dart';
import 'package:flutter_application_6/providerbasket/providerbas.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
       create: (context) =>Providerbas() ,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: MyWidget(),
      ),
    );
  }
}
