import 'package:flutter/material.dart';
import 'package:masacorporal/models/formModel.dart';
import 'dart:async';
import 'imc.dart'; 

class FormScreen extends StatefulWidget {
  const  FormScreen({super.key});

  @override
  State<FormScreen> createState() => _FormScreen();
}

class _FormScreen extends State<FormScreen> {
  var heightController = TextEditingController();
  final weightController = TextEditingController();
  final _formKey = GlobalKey<FormState>();


  @override
  Widget build (BuildContext context){
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Form Screen'),
      ),
      body: Center(
        child: Row(
          children: [
            Expanded(
              child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: heightController,
                          keyboardType: TextInputType.number, 
                          decoration: const InputDecoration(
                            labelText: 'Height (cm)',
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty || double.tryParse(value) == null || double.parse(value) <= 0) {
                              return "Indroduce una altura válida";
                            }
                            return null;
                          }
                        ),
                      ),
                      Expanded(
                        child: TextFormField(
                          controller: weightController,
                          keyboardType: TextInputType.number, 
                          decoration: const InputDecoration(
                            labelText: 'Weight (kg)',
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty || double.tryParse(value) == null || double.parse(value) <= 0) {
                              return "Indroduce una altura válida";
                            }
                            return null;
                          }
                        ),
                      ),
                    ]
                  )
                ) 
            ),
            ElevatedButton(
              style: ButtonStyle(
                backgroundColor: WidgetStateProperty.all<Color>(Colors.green),
                foregroundColor: WidgetStateProperty.all<Color>(Colors.white),
              ),
              onPressed:() {
                if (_formKey.currentState!.validate()) {
                  final imcModel = IMCModel(
                    height: double.parse(heightController.text) / 100,
                    weight: double.parse(weightController.text)
                  );
                  Navigator.pop(context, imcModel);                 
                }
              }, 
              child: const Text("Guardar y continuar")
            )
          ],
        ),
      ),
    );
  }

  void _validate() {
    if (_formKey.currentState!.validate()) {
      // Process data.
    }
  }
}