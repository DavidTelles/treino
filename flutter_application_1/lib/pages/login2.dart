import 'package:flutter/material.dart';
import 'package:flutter_application_1/controller/app.dart';
import 'package:flutter_application_1/styles/styles.dart';
import 'package:flutter_application_1/toast/toast.dart';

class Login2 extends StatefulWidget {
  const Login2({super.key});

  @override
  State<Login2> createState() => _Login2State();
}

class _Login2State extends State<Login2> {
  var obscureText = true;
  String emailCorreto = 'david@gmail.com';
  String senhaCorreta = '1234';
  final email = TextEditingController();
  final senha = TextEditingController();
  final keyForm = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: .all(10),
        child: Center(
          child: Form(
            key: keyForm,
            child: Column(
              mainAxisAlignment: .center,
              children: [
                Image.asset('assets/coleta-ja.png', height: 120),
                Text(
                  'Seja bem vindo!',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 30),
                TextFormField(
                  controller: email,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Porfavor insira algum dado!";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    hintText: 'Email',
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    suffixIcon: Icon(Icons.email),
                  ),
                  keyboardType: TextInputType.emailAddress,
                ),
                SizedBox(height: 10),
                TextFormField(
                  controller: senha,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Porfavor insira algum dado!";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    hintText: 'Senha',
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    suffixIcon: IconButton(
                      onPressed: () {
                        obscureText = !obscureText;
                        setState(() {});
                      },
                      icon: obscureText
                          ? Icon(Icons.visibility_off)
                          : Icon(Icons.remove_red_eye),
                    ),
                  ),
                  obscureText: obscureText,
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () async {
                    if (keyForm.currentState!.validate()) {
                      await App.login(context, email.text, senha.text);
                    }
                  },
                  child: Text('Login'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
