import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "http://192.168.0.102:8000";
  
  Future<List<dynamic>> obtenerUsuarios() async {
    final url = Uri.parse("$baseUrl/api/usuarios/");

    final response = await http.get(url);

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception(
        "Error ${response.statusCode}: ${response.body}",
      );
    }
  }
}
