import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatefulWidget {
  @override
  MyAppState createState() => MyAppState();
}

class MyAppState extends State<MyApp> {
  double _numberFrom = 0;
  double _result = 0;

  final List<String> _measures = [
    'meters',
    'kilometers',
    'grams',
    'kilograms',
    'feet',
    'miles',
    'pounds (lbs)',
    'ounces',
  ];

  String? _fromMeasure;
  String? _toMeasure;

  @override
  void initState() {
    super.initState();
    _fromMeasure = _measures[0]; // unité de départ par défaut
    _toMeasure = _measures[1]; // unité d’arrivée par défaut
  }

  void _convert() {
    setState(() {
      // Exemple simple de conversion (à compléter selon besoin)
      if (_fromMeasure == 'meters' && _toMeasure == 'kilometers') {
        _result = _numberFrom / 1000;
      } else if (_fromMeasure == 'kilometers' && _toMeasure == 'meters') {
        _result = _numberFrom * 1000;
      } else {
        _result = _numberFrom; // aucune conversion spécifique
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Measures Converter',
      home: Scaffold(
        appBar: AppBar(title: Text('Measures Converter')),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Champ de saisie
              TextField(
                decoration: InputDecoration(
                  labelText: "Enter a value",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                onChanged: (text) {
                  var rv = double.tryParse(text);
                  if (rv != null) {
                    setState(() {
                      _numberFrom = rv;
                    });
                  }
                },
              ),
              SizedBox(height: 20),

              // Choix unité de départ
              DropdownButton<String>(
                value: _fromMeasure,
                items: _measures.map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: (newValue) {
                  setState(() {
                    _fromMeasure = newValue;
                  });
                },
              ),

              // Choix unité d’arrivée
              DropdownButton<String>(
                value: _toMeasure,
                items: _measures.map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: (newValue) {
                  setState(() {
                    _toMeasure = newValue;
                  });
                },
              ),

              SizedBox(height: 20),

              // Bouton de conversion
              ElevatedButton(onPressed: _convert, child: Text("Convert")),

              SizedBox(height: 20),

              // Résultat affiché
              Text(
                "Result: $_result $_toMeasure",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
