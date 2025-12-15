import 'package:flutter/material.dart';

//void main() {
//  runApp(const MyApp());
//}

class Bai3App extends StatelessWidget {
  const Bai3App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BMI Calculator',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        scaffoldBackgroundColor: const Color(0xFFF0F8F8),
      ),
      home: const BMIScreen(),
    );
  }
}

class BMIScreen extends StatefulWidget {
  const BMIScreen({super.key});

  @override
  State<BMIScreen> createState() => _BMIScreenState();
}

class _BMIScreenState extends State<BMIScreen> {
  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();

  double? _bmiResult;
  String _classification = "";

  void _calculateBMI() {
    FocusScope.of(context).unfocus();

    String heightText = _heightController.text;
    String weightText = _weightController.text;

    if (heightText.isNotEmpty && weightText.isNotEmpty) {
      double height = double.tryParse(heightText) ?? 0;
      double weight = double.tryParse(weightText) ?? 0;

      if (height > 0 && weight > 0) {
        double bmi = weight / (height * height);

        String type;
        if (bmi < 18.5) {
          type = "Thiếu cân";
        } else if (bmi < 25) {
          type = "Bình thường";
        } else if (bmi < 30) {
          type = "Thừa cân";
        } else {
          type = "Béo phì";
        }

        setState(() {
          _bmiResult = bmi;
          _classification = type;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // --- HEADER ---
      appBar: AppBar(
        title: const Text("Tính chỉ số BMI"),
        centerTitle: true,
        backgroundColor: const Color(0xFF00796B),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.blueAccent.withOpacity(0.3)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      blurRadius: 10,
                      spreadRadius: 2,
                    )
                  ],
                ),
                child: Column(
                  children: [
                    TextField(
                      controller: _heightController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      decoration: InputDecoration(
                        labelText: "Chiều cao (m)",
                        prefixIcon: const Icon(Icons.height),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        hintText: "VD: 1.7",
                      ),
                    ),
                    
                    const SizedBox(height: 15),

                    TextField(
                      controller: _weightController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      decoration: InputDecoration(
                        labelText: "Cân nặng (kg)",
                        prefixIcon: const Icon(Icons.line_weight),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        hintText: "VD: 60",
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: 180,
                height: 45,
                child: ElevatedButton.icon(
                  onPressed: _calculateBMI,
                  icon: const Icon(Icons.calculate),
                  label: const Text(
                    "Tính BMI",
                    style: TextStyle(fontSize: 16),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF00796B), // Màu nút trùng màu header
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 40),

              if (_bmiResult != null) ...[
                Text(
                  "Chỉ số BMI: ${_bmiResult!.toStringAsFixed(2)}",
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.redAccent,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  "Phân loại: $_classification",
                  style: const TextStyle(
                    fontSize: 20,
                    color: Colors.redAccent,
                  ),
                ),
              ]
            ],
          ),
        ),
      ),
    );
  }
}