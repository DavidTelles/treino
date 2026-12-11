import 'package:flutter/material.dart';
import 'package:flutter_application_1/pages/home.dart';
import 'package:flutter_application_1/styles/styles.dart';
import 'package:flutter_application_1/toast/toast.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final email = TextEditingController();
  final senha = TextEditingController();
  bool obscureText = true;
  final formKey = GlobalKey<FormState>();
  String emailCorreto = 'david@gmail.com';
  String senhaCorreto = '1234';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: .all(8),
          child: Form(
            key: formKey,
            child: Column(
              mainAxisAlignment: .center,
              spacing: 10,
              children: [
                Image.asset('assets/coleta-ja.png', height: 100),
                Text(
                  'Bem-vindo',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                TextFormField(
                  controller: email,
                  keyboardType: TextInputType.emailAddress,
                  // maxLines: 3,
                  decoration: inputDecoration(
                    'Email',
                  ).copyWith(suffixIcon: Icon(Icons.email)),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Campo Obrigatorio';
                    }
                  },
                ),
                TextFormField(
                  controller: senha,
                  obscureText: obscureText,
                  // inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  enabled: true,
                  maxLength: 50,
                  decoration: inputDecoration('Senha').copyWith(
                    suffixIcon: IconButton(
                      onPressed: () {
                        obscureText = !obscureText;
                        setState(() {});
                      },
                      icon: Icon(
                        obscureText ? Icons.visibility : Icons.visibility_off,
                      ),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Campo obrigatorio';
                    }

                    if (value.length > 6) {
                      return 'Senha dever ser menor do que 6';
                    }
                  },
                ),
                // TextFormField(
                //   controller: senha,
                //   obscureText: obscureText,
                //   decoration: inputDecoration('Senha').copyWith(
                //     suffixIcon: GestureDetector(
                //       onLongPress: () {
                //         obscureText = !obscureText;
                //         setState(() {});
                //       },
                //       onLongPressEnd: (details) {
                //         obscureText = !obscureText;
                //         setState(() {});
                //       },
                //       child: Icon(
                //         obscureText ? Icons.visibility : Icons.visibility_off,
                //       ),
                //     ),
                //   ),
                // ),
                SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      if (email.text == emailCorreto &&
                          senha.text == senhaCorreto) {
                        Navigator.pushReplacementNamed(context, '/Home');
                      } else {
                        MyToast.erro('Dados invalidos');
                      }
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

InputDecoration inputDecoration(String hint) {
  return InputDecoration(
    hintText: hint,
    // labelText: 'teste',
    // border: OutlineInputBorder(
    //   borderRadius: BorderRadius.circular(10),
    //   borderSide: BorderSide(color: Cores.verde, width: 2),
    // ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: Cores.verde, width: 2),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: Cores.verde, width: 2),
    ),
    // errorBorder: OutlineInputBorder(),
  );
}
