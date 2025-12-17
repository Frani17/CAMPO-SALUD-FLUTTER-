import 'package:flutter/material.dart';
import 'services/api_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final api = ApiService();

  try {
    final usuarios = await api.obtenerUsuarios();
    print(usuarios);
  } catch (e) {
    print("ERROR: $e");
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(
        body: Center(
          child: Text('App Campo Salud'),
        ),
      ),
    );
  }
}
