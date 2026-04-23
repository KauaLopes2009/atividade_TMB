import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TMBPage(),
    );
  }
}

class TMBPage extends StatefulWidget {
  const TMBPage({super.key});

  @override
  State<TMBPage> createState() => _TMBPageState();
}

class _TMBPageState extends State<TMBPage> {
  final idadeController = TextEditingController();
  final pesoController = TextEditingController();
  final alturaController = TextEditingController();

  String genero = "Masculino";
  double? fatorAtividade; // agora pode ser null
  double resultado = 0;

  void calcular() {
    double idade = double.tryParse(idadeController.text) ?? 0;
    double peso = double.tryParse(pesoController.text) ?? 0;
    double altura = double.tryParse(alturaController.text) ?? 0;

    double fator = fatorAtividade ?? 1.2; // valor padrão se não escolher

    double tmb;

    if (genero == "Masculino") {
      tmb =
          fator * (66 + (13.7 * peso) + (5 * altura) - (6.8 * idade));
    } else {
      tmb =
          fator *
          (655 + (9.6 * peso) + (1.8 * altura) - (4.7 * idade));
    }

    setState(() {
      resultado = tmb;
    });
  }

  Widget campo(String label, String hint, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: label,
          hintText: "Ex: $hint",
          floatingLabelBehavior: FloatingLabelBehavior.always,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(232, 255, 253, 253),
      appBar: AppBar(
        title: const Text("Calculadora de TMB"),
        backgroundColor: Color.fromARGB(255, 128, 167, 212),
        actions: const [Icon(Icons.settings)],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    campo("Idade", "30", idadeController),
                    campo("Peso (kg)", "75", pesoController),
                    campo("Altura (cm)", "170", alturaController),

                    const SizedBox(height: 10),

                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Selecione o gênero:",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),

                    Row(
                      children: [
                        Radio(
                          value: "Masculino",
                          groupValue: genero,
                          onChanged: (value) {
                            setState(() => genero = value!);
                          },
                        ),
                        const Text("Masculino"),
                        Radio(
                          value: "Feminino",
                          groupValue: genero,
                          onChanged: (value) {
                            setState(() => genero = value!);
                          },
                        ),
                        const Text("Feminino"),
                      ],
                    ),

                    const SizedBox(height: 10),

                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Nível de atividade física:",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),

                    DropdownButtonFormField<double>(
                      value: fatorAtividade,
                      hint: const Text(
                          "Selecione seu nível de atividade física"),
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: 1.2,
                          child: Text(
                              "Sedentário (pouco ou nenhum exercício)"),
                        ),
                        DropdownMenuItem(
                          value: 1.375,
                          child:
                              Text("Levemente ativo (1-3 dias/semana)"),
                        ),
                        DropdownMenuItem(
                          value: 1.55,
                          child: Text(
                              "Moderadamente ativo (3-5 dias/semana)"),
                        ),
                        DropdownMenuItem(
                          value: 1.725,
                          child:
                              Text("Altamente ativo (6-7 dias/semana)"),
                        ),
                        DropdownMenuItem(
                          value: 1.9,
                          child: Text(
                              "Extremamente ativo (2x/dia ou trabalho físico)"),
                        ),
                      ],
                      onChanged: (value) {
                        setState(() => fatorAtividade = value);
                      },
                    ),

                    const SizedBox(height: 15),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: calcular,
                        child: const Text("Calcular"),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 15),

            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const Text(
                      "Resultado da TMB:",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "${resultado.toStringAsFixed(0)} kcal/dia",
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text("Clique para calcular"),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}