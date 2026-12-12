import 'package:coffe_login_page/toast/toast.dart';
import 'package:flutter/material.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  bool isChecked = false;
  final emailCorreto = 'david@gmail.com';
  final senhaCorreta = '1234';
  final email = TextEditingController();
  final senha = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Image.asset(
            'assets/img/logo.png',
            height: 100,
            fit: BoxFit.cover,
          ),
          centerTitle: true,
          toolbarHeight: 300,
        ),
        body: Center(
          child: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  Text(
                    'Welcome back',
                    style: TextStyle(
                      color: Colors.pink[400],
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(
                    width: 300,
                    height: 56,
                    child: TextFormField(
                      controller: email,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return MyToast.error('Porfavor insira um email');
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        icon: Icon(Icons.email),
                        label: Text('Email'),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 300,
                    height: 56,
                    child: TextFormField(
                      controller: senha,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return MyToast.error('Porfavor insira uma senha');
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        icon: Icon(Icons.lock),
                        label: Text('Password'),
                      ),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: .spaceEvenly,
                    spacing: 20,
                    children: [
                      Row(
                        children: [
                          Checkbox(
                            value: isChecked,
                            onChanged: (bool? value) {
                              setState(() {
                                isChecked = value ?? false;
                              });
                            },
                            activeColor: Colors.pink[400],
                          ),
                          Text(
                            'Remember me',
                            style: TextStyle(color: Colors.pink[400]),
                          ),
                        ],
                      ),
                      Text(
                        'Forgot Password?',
                        style: TextStyle(color: Colors.pink[400]),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            if (email.text == emailCorreto &&
                                senha.text == senhaCorreta) {
                              Navigator.pushReplacementNamed(context, '/home');
                            } else {
                              MyToast.error('Email ou senha invalidos');
                            }
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.pink[400],
                          foregroundColor: Colors.white,
                          fixedSize: Size(300, 40),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        child: Text('Login'),
                      ),
                    ],
                  ),
                  SizedBox(height: 70),
                  Column(
                    children: [
                      SizedBox(height: 30),
                      Text('Or Login with'),
                      SizedBox(height: 30),
                      Row(
                        mainAxisAlignment: .center,
                        spacing: 30,
                        children: [
                          ClipOval(
                            child: Image.asset(
                              'assets/img/facebook.png',
                              width: 40,
                              height: 40,
                              fit: BoxFit.cover,
                            ),
                          ),
                          ClipOval(
                            child: Image.asset(
                              'assets/img/instagram.png',
                              width: 40,
                              height: 40,
                              fit: BoxFit.cover,
                            ),
                          ),
                          ClipOval(
                            child: Image.asset(
                              'assets/img/linkedin.png',
                              width: 40,
                              height: 40,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 30),
                      Row(
                        mainAxisAlignment: .center,
                        children: [
                          Text("Don't have account? "),
                          Text(
                            "Sing up",
                            style: TextStyle(color: Colors.pink[400]),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
