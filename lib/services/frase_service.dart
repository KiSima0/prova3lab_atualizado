import 'dart:convert';

import 'package:http/http.dart' as http;

class FraseService {
  Future<String> buscarFrase() async {
    final url = Uri.parse(
      'https://api.adviceslip.com/advice',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final dados = jsonDecode(response.body);

      return dados['slip']['advice'];
    } else {
      return 'Não foi possível carregar a frase.';
    }
  }
}