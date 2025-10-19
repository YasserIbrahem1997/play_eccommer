import 'package:e_commerce_with_odoo/version/my_app.dart';
import 'package:flutter/material.dart';

void main() async {
  // String baseUrl = 'http://192.168.1.211:8269';
  // String baseUrl = 'http://62.77.152.157:10018';
  // String baseUrl = 'https://marsa.itvision.pro';
  String baseUrl = 'http://192.168.137.1:8269';
  await initServices(baseUrl);

  runApp(const MyApp());
}
