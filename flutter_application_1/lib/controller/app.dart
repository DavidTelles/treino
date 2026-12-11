import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/toast/toast.dart';
import 'package:http/http.dart' as http;

class App {
  static List modalidades = [];
  static String token = '';
  static Map usuarioLogado = {};
  static String baseUrl = 'http://10.91.226.98:8080/api/v1';

  static login(BuildContext context, String email, String senha) async {
    try {
      final url = Uri.parse('$baseUrl/auth/login');
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'password': senha}),
      );

      print('Body:${response.body}');
      print('Status:${response.statusCode}');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        token = data['token'];
        usuarioLogado = data['user'];
        Navigator.pushReplacementNamed(context, '/Home');
        MyToast.get('Login com sucesso!');
      } else {
        MyToast.erro('Erro ao fazer login');
      }
    } catch (e) {
      print(e);
    }
  }
}
