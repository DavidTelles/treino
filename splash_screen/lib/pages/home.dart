import 'dart:async';
import 'package:flutter/material.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const Home()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Icon(Icons.edit)));
  }
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<Widget> destinos = [
    NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
    NavigationDestination(
      icon: Icon(Icons.notifications),
      label: 'Notificações',
    ),
    NavigationDestination(icon: Icon(Icons.settings), label: 'Configurações'),
  ];

  int currentPageIndex = 0;
  final PageController pageController = PageController();
  int currentCarroselIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: NavigationBar(
        onDestinationSelected: (value) {
          setState(() {
            currentPageIndex = value;
          });
        },
        selectedIndex: currentPageIndex,
        indicatorColor: Colors.pink[300],
        destinations: destinos,
      ),
      body: <Widget>[
        Padding(
          padding: .all(8),
          child: Center(
            child: Column(
              mainAxisAlignment: .center,
              children: [
                Text(
                  'Home',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, '/');
                  },
                  child: Text('Voltar'),
                ),
              ],
            ),
          ),
        ),
        Column(
          mainAxisAlignment: .center,
          children: [
            SizedBox(
              height: 200,
              child: PageView(
                controller: pageController,
                onPageChanged: (value) {
                  setState(() {
                    currentCarroselIndex = value;
                  });
                },
                children: [
                  Container(
                    margin: EdgeInsets.all(8),
                    color: Colors.red,
                    child: Center(child: Text('Página 1')),
                  ),
                  Container(
                    margin: EdgeInsets.all(8),
                    color: Colors.blue,
                    child: Center(child: Text('Página 2')),
                  ),
                  Container(
                    margin: EdgeInsets.all(8),
                    color: Colors.green,
                    child: Center(child: Text('Página 3')),
                  ),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                3,
                (index) => currentCarroselIndex == index
                    ? Icon(Icons.circle)
                    : Icon(Icons.circle_outlined),
              ),
            ),
          ],
        ),
        const Center(
          child: Text(
            'Configurações',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),
      ][currentPageIndex],
    );
  }
}
