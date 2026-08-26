import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/abastecimento.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Abastecimento> abastecimentos = [];

  @override
  void initState() {
    super.initState();
    carregar();
  }

  Future<void> carregar() async {
    final prefs = await SharedPreferences.getInstance();
    final dados = prefs.getString('abastecimentos');

    if (dados != null) {
      setState(() {
        abastecimentos = (jsonDecode(dados) as List)
            .map((e) => Abastecimento.fromMap(Map<String, dynamic>.from(e)))
            .toList();
      });
    }
  }

  Future<void> salvar() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      'abastecimentos',
      jsonEncode(abastecimentos.map((e) => e.toMap()).toList()),
    );
  }

  void formulario([int? index]) {
    final item = index == null ? null : abastecimentos[index];

    final data = TextEditingController(text: item?.data ?? '');
    final combustivel = TextEditingController(text: item?.combustivel ?? '');
    final litros = TextEditingController(text: item?.litros.toString() ?? '');
    final valor = TextEditingController(text: item?.valorPago.toString() ?? '');
    final km = TextEditingController(
      text: item?.quilometragem.toString() ?? '',
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(index == null ? 'Novo abastecimento' : 'Editar'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            campo(data, 'Data'),
            campo(combustivel, 'Combustível'),
            campo(litros, 'Litros'),
            campo(valor, 'Valor'),
            campo(km, 'Quilometragem'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Cancelar',
              style: TextStyle(color: Color(0xFFB71C1C)),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFB71C1C),
              foregroundColor: Colors.white,
            ),
            onPressed: () async {
              final novo = Abastecimento(
                data: data.text,
                combustivel: combustivel.text,
                litros: double.tryParse(litros.text) ?? 0,
                valorPago: double.tryParse(valor.text) ?? 0,
                quilometragem: double.tryParse(km.text) ?? 0,
              );

              setState(() {
                index == null
                    ? abastecimentos.add(novo)
                    : abastecimentos[index] = novo;
              });

              await salvar();
              if (context.mounted) Navigator.pop(context);
            },
            child: const Text('Salvar'),
          ),
        ],
      ),
    );
  }

  Widget campo(TextEditingController controller, String texto) {
    return TextField(
      controller: controller,
      keyboardType: texto == 'Data' || texto == 'Combustível'
          ? TextInputType.text
          : TextInputType.number,
      decoration: InputDecoration(
        labelText: texto,
        labelStyle: const TextStyle(color: Color(0xFFB71C1C)),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Color(0xFFB71C1C)),
        ),
      ),
    );
  }

  void excluir(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(
          'Excluir',
          style: TextStyle(color: Color(0xFFB71C1C)),
        ),
        content: const Text('Deseja excluir este abastecimento?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Não',
              style: TextStyle(color: Color(0xFFB71C1C)),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFB71C1C),
              foregroundColor: Colors.white,
            ),
            onPressed: () async {
              setState(() => abastecimentos.removeAt(index));
              await salvar();
              if (context.mounted) Navigator.pop(context);
            },
            child: const Text('Sim'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Container(
              height: 65,
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: const Color(0xFFB71C1C)),
                ),
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.maybePop(context),
                    icon: const Icon(
                      Icons.arrow_back,
                      color: Color(0xFFB71C1C),
                    ),
                  ),
                  const Expanded(
                    child: Text(
                      'Abastecimentos',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFB71C1C),
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => formulario(),
                    icon: const Icon(
                      Icons.add,
                      size: 32,
                      color: Color(0xFFB71C1C),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: abastecimentos.isEmpty
                  ? const Center(
                      child: Text(
                        'Nenhum abastecimento',
                        style: TextStyle(color: Color(0xFFB71C1C)),
                      ),
                    )
                  : ListView.builder(
                      itemCount: abastecimentos.length,
                      itemBuilder: (context, index) {
                        final item = abastecimentos[index];

                        return InkWell(
                          onTap: () => formulario(index),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 25,
                              vertical: 15,
                            ),
                            decoration: BoxDecoration(
                              border: Border(
                                bottom: BorderSide(
                                  color: const Color(0xFFFFCDD2),
                                ),
                              ),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    '${item.combustivel}\n'
                                    '${item.litros} L • '
                                    'R\$ ${item.valorPago.toStringAsFixed(2)}',
                                    style: const TextStyle(
                                      fontSize: 17,
                                      color: Color(0xFF7F0000),
                                    ),
                                  ),
                                ),
                                IconButton(
                                  onPressed: () => excluir(index),
                                  icon: const Icon(
                                    Icons.close,
                                    size: 30,
                                    color: Color(0xFFB71C1C),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
