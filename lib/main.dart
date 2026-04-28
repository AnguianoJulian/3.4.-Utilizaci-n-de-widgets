import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PokemonScreen(),
    );
  }
}

class PokemonScreen extends StatefulWidget {
  const PokemonScreen({super.key});

  @override
  State<PokemonScreen> createState() => _PokemonScreenState();
}

class _PokemonScreenState extends State<PokemonScreen> {
  String nombre = "";
  String imagen = "";
  String peso = "";
  String altura = "";
  bool loading = true;
  final TextEditingController controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    obtenerPokemon("pikachu");
  }

  Future<void> obtenerPokemon(String nombrePokemon) async {
    setState(() {
      loading = true;
    });

    final url =
        Uri.parse('https://pokeapi.co/api/v2/pokemon/$nombrePokemon');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        setState(() {
          nombre = data['name'];
          imagen = data['sprites']['front_default'];
          peso = data['weight'].toString();
          altura = data['height'].toString();
          loading = false;
        });
      } else {
        throw Exception("No encontrado");
      }
    } catch (e) {
      setState(() {
        nombre = "No encontrado";
        imagen = "";
        peso = "";
        altura = "";
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pokémon App"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // 🔍 BUSCADOR
            TextField(
              controller: controller,
              onSubmitted: (value) {
                if (value.isNotEmpty) {
                  obtenerPokemon(value.toLowerCase());
                }
              },
              decoration: InputDecoration(
                hintText: "Busca un Pokémon (ej: pikachu)",
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () {
                    if (controller.text.isNotEmpty) {
                      obtenerPokemon(controller.text.toLowerCase());
                    }
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 30),

            // 🔄 LOADING
            if (loading)
              const CircularProgressIndicator()
            else
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // 🖼️ IMAGEN
                      if (imagen.isNotEmpty)
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.yellow[100],
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Image.network(
                            imagen,
                            height: 150,
                            errorBuilder: (_, __, ___) =>
                                const Icon(Icons.error, size: 100),
                          ),
                        ),

                      const SizedBox(height: 20),

                      // 📝 NOMBRE
                      Text(
                        nombre.toUpperCase(),
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      // 📊 DATOS
                      if (peso.isNotEmpty && altura.isNotEmpty) ...[
                        Text("Peso: $peso"),
                        Text("Altura: $altura"),
                      ],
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