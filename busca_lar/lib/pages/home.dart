import 'package:busca_lar/toast/toast.dart';
import 'package:flutter/material.dart';

enum SingingOpition { cartao, pix, boleto }

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final formKey = GlobalKey<FormState>();

  final List<String> chips = [
    'Aceita pets',
    'Mobiliado',
    'Perto do metrô',
    'Sem fiador',
    'Varanda',
    'Piscina',
    'Tour virtual',
  ];

  Set<String> selectedChips = {};

  final List<String> menuOptions = [
    'Casa',
    'Apartamento',
    'Condomínio',
    'Barraca',
  ];

  String? valorSelecionado = null;

  RangeValues _currentRangeValues = const RangeValues(0, 100000);
  double _currenteSliderValue = 0;
  bool _currentSwitch = false;
  bool isChecked = false;
  SingingOpition? _opition = null;

  final Color primaryColor = const Color(0xFF3157D5);
  final Color backgroundColor = const Color(0xFFF5F6FA);
  final Color textColor = const Color(0xFF202A44);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: backgroundColor,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(seedColor: primaryColor),
      ),
      home: Scaffold(
        body: SingleChildScrollView(
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(22),
              child: Center(
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 15),

                      const Text(
                        'BuscaLar',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF3157D5),
                          letterSpacing: 2,
                        ),
                      ),

                      const SizedBox(height: 12),

                      Text(
                        'Encontre seu novo lar.',
                        style: TextStyle(
                          fontSize: 29,
                          fontWeight: FontWeight.bold,
                          color: textColor,
                          letterSpacing: -0.8,
                        ),
                      ),

                      const SizedBox(height: 10),

                      const Text(
                        'Selecione suas preferências e encontre o imóvel ideal.',
                        style: TextStyle(
                          fontSize: 15,
                          color: Color(0xFF858B9A),
                          height: 1.5,
                        ),
                      ),

                      const SizedBox(height: 32),

                      _sectionTitle('Características'),
                      const SizedBox(height: 15),

                      Wrap(
                        spacing: 10,
                        runSpacing: 12,
                        children: List.generate(
                          chips.length,
                          (index) => FilterChip(
                            label: Text(chips[index]),
                            selected: selectedChips.contains(chips[index]),
                            onSelected: (bool value) {
                              setState(() {
                                if (value) {
                                  selectedChips.add(chips[index]);
                                } else {
                                  selectedChips.remove(chips[index]);
                                }
                              });
                            },
                            backgroundColor: Colors.white,
                            selectedColor: const Color(0xFFE2EAFE),
                            checkmarkColor: primaryColor,
                            labelStyle: TextStyle(
                              color: selectedChips.contains(chips[index])
                                  ? primaryColor
                                  : const Color(0xFF50596B),
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                              side: BorderSide(
                                color: selectedChips.contains(chips[index])
                                    ? primaryColor
                                    : const Color(0xFFE5E8EF),
                              ),
                            ),
                            showCheckmark: true,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 5,
                              vertical: 7,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 32),

                      _sectionTitle('Tipo de imóvel'),
                      const SizedBox(height: 13),

                      _container(
                        child: DropdownButtonFormField<String?>(
                          value: valorSelecionado,
                          decoration: const InputDecoration(
                            hintText: 'Selecione o tipo do imóvel',
                            hintStyle: TextStyle(
                              color: Color(0xFF9298A6),
                              fontSize: 14,
                            ),
                            border: InputBorder.none,
                          ),
                          isExpanded: true,
                          borderRadius: BorderRadius.circular(15),
                          icon: Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: primaryColor,
                            size: 26,
                          ),
                          items: menuOptions.map((i) {
                            return DropdownMenuItem<String>(
                              value: i,
                              child: Text(
                                i,
                                style: const TextStyle(
                                  color: Color(0xFF353D50),
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              valorSelecionado = value!;
                            });
                          },
                        ),
                      ),

                      const SizedBox(height: 32),

                      _sectionTitle('Faixa de preço'),
                      const SizedBox(height: 8),

                      _container(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Selecione o intervalo desejado',
                              style: TextStyle(
                                fontSize: 13,
                                color: Color(0xFF858B9A),
                              ),
                            ),

                            const SizedBox(height: 15),

                            RangeSlider(
                              values: _currentRangeValues,
                              max: 100000,
                              divisions: 50,
                              activeColor: primaryColor,
                              inactiveColor: const Color(0xFFE2E6F0),
                              labels: RangeLabels(
                                _currentRangeValues.start.round().toString(),
                                _currentRangeValues.end.round().toString(),
                              ),
                              onChanged: (RangeValues values) {
                                setState(() {
                                  _currentRangeValues = values;
                                });
                              },
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 28),

                      _sectionTitle('Distância desejada'),
                      const SizedBox(height: 13),

                      _container(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Distância máxima',
                              style: TextStyle(
                                fontSize: 14,
                                color: Color(0xFF50596B),
                                fontWeight: FontWeight.w500,
                              ),
                            ),

                            const SizedBox(height: 12),

                            Slider(
                              value: _currenteSliderValue,
                              max: 100,
                              activeColor: primaryColor,
                              inactiveColor: const Color(0xFFE2E6F0),
                              onChanged: (double values) {
                                setState(() {
                                  _currenteSliderValue = values;
                                });
                              },
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 28),

                      _sectionTitle('Preferências adicionais'),
                      const SizedBox(height: 13),

                      _container(
                        child: SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: const Text(
                            'Somente imóveis verificados',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF353D50),
                            ),
                          ),
                          subtitle: const Text(
                            'Exibir apenas anúncios verificados',
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF858B9A),
                            ),
                          ),
                          value: _currentSwitch,
                          activeColor: primaryColor,
                          onChanged: (bool value) {
                            setState(() {
                              _currentSwitch = value;
                            });
                          },
                        ),
                      ),

                      const SizedBox(height: 28),

                      _sectionTitle('Forma de pagamento'),
                      const SizedBox(height: 13),

                      _container(
                        child: RadioGroup<SingingOpition>(
                          groupValue: _opition,
                          onChanged: (SingingOpition? value) {
                            setState(() {
                              _opition = value;
                            });
                          },
                          child: const Column(
                            children: <Widget>[
                              ListTile(
                                contentPadding: EdgeInsets.zero,
                                title: Text(
                                  'Cartão',
                                  style: TextStyle(fontSize: 14),
                                ),
                                leading: Radio<SingingOpition>(
                                  value: SingingOpition.cartao,
                                ),
                              ),
                              Divider(height: 1),
                              ListTile(
                                contentPadding: EdgeInsets.zero,
                                title: Text(
                                  'Pix',
                                  style: TextStyle(fontSize: 14),
                                ),
                                leading: Radio<SingingOpition>(
                                  value: SingingOpition.pix,
                                ),
                              ),
                              Divider(height: 1),
                              ListTile(
                                contentPadding: EdgeInsets.zero,
                                title: Text(
                                  'Boleto',
                                  style: TextStyle(fontSize: 14),
                                ),
                                leading: Radio<SingingOpition>(
                                  value: SingingOpition.boleto,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 25),

                      _container(
                        child: CheckboxListTile(
                          contentPadding: EdgeInsets.zero,
                          controlAffinity: ListTileControlAffinity.leading,
                          title: const Text(
                            'Aceitar termos de uso',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF353D50),
                            ),
                          ),
                          value: isChecked,
                          activeColor: primaryColor,
                          onChanged: (bool? value) {
                            setState(() {
                              isChecked = value!;
                            });
                          },
                        ),
                      ),

                      const SizedBox(height: 28),

                      SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton(
                          onPressed: () {
                            if (selectedChips.isEmpty) {
                              return MyToast.error(
                                'Porfavor, serecione uma caracteristica antes da busca!',
                              );
                            }

                            if (valorSelecionado == null) {
                              return MyToast.error(
                                'Porfavor, serecione o tipo do imóvel antes da busca!',
                              );
                            }

                            if (_opition == null) {
                              return MyToast.error(
                                'Porfavor, informe a forma de pagamento!',
                              );
                            }

                            if (isChecked == false) {
                              return MyToast.error(
                                'Porfavor, aceite os termos de uso!',
                              );
                            }

                            return MyToast.sucess(
                              'Em poucos instantes acharemos um lar para você!',
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryColor,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                          child: const Text(
                            'Procurar imóveis',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 25),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.bold,
        color: textColor,
      ),
    );
  }

  Widget _container({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E8EF)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.025),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }
}
