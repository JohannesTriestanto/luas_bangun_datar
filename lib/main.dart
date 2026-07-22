import 'package:flutter/material.dart';

void main() {
  runApp(const LuasApp());
}

class LuasApp extends StatelessWidget {
  const LuasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Luas Persegi Panjang",
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController panjangController = TextEditingController();

  final TextEditingController lebarController = TextEditingController();

  double hasil = 0;

  void hitungLuas() {
    if (panjangController.text.isEmpty || lebarController.text.isEmpty) {
      return;
    }

    double panjang = double.parse(panjangController.text);

    double lebar = double.parse(lebarController.text);

    setState(() {
      hasil = panjang * lebar;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(30),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xff6A5AE0), Color(0xff8B5CF6)],
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(40),
                    bottomRight: Radius.circular(40),
                  ),
                ),

                child: Column(
                  children: [
                    const SizedBox(height: 10),

                    const Icon(
                      Icons.calculate_rounded,
                      size: 80,
                      color: Colors.white,
                    ),

                    const SizedBox(height: 15),

                    const Text(
                      "Kalkulator Luas",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 5),

                    const Text(
                      "Flutter & Dart",
                      style: TextStyle(color: Colors.white70, fontSize: 18),
                    ),

                    const SizedBox(height: 10),

                    const Text(
                      "Hitung luas persegi panjang dengan mudah.",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white, fontSize: 15),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // Input Card
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),

                child: Card(
                  elevation: 10,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),

                  child: Padding(
                    padding: const EdgeInsets.all(20),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        const Text(
                          "Masukkan Data",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 20),

                        TextField(
                          controller: panjangController,
                          keyboardType: TextInputType.number,

                          decoration: InputDecoration(
                            labelText: "Panjang",

                            prefixIcon: const Icon(Icons.straighten),

                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        TextField(
                          controller: lebarController,
                          keyboardType: TextInputType.number,

                          decoration: InputDecoration(
                            labelText: "Lebar",

                            prefixIcon: const Icon(Icons.square_foot),

                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                        ),

                        const SizedBox(height: 25),

                        SizedBox(
                          width: double.infinity,
                          height: 55,

                          child: ElevatedButton(
                            onPressed: hitungLuas,

                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xff6A5AE0),

                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),

                            child: const Text(
                              "HITUNG LUAS",
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // Hasil Card
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),

                child: Card(
                  elevation: 10,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),

                  child: Padding(
                    padding: const EdgeInsets.all(25),

                    child: Column(
                      children: [
                        const Text(
                          "Hasil Luas",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 20),

                        Text(
                          "$hasil cm²",
                          style: const TextStyle(
                            fontSize: 40,
                            color: Color(0xff6A5AE0),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
