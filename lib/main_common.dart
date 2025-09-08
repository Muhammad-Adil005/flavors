import 'package:flutter/material.dart';

import 'flavor_config.dart';

void mainCommon({
  required Flavor flavor,
  required String baseUrl,
  required String name,
}) {
  FlavorConfig(flavor: flavor, baseUrl: baseUrl, name: name);
  runApp(FlutterApp());
}

class FlutterApp extends StatelessWidget {
  const FlutterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text(FlavorConfig.instance.name),
        ),
        body: Center(child: Text(FlavorConfig.instance.baseUrl)),
      ),
    );
  }
}

//split entry points main_dev.dart main_prod.dart main_staging.dart
