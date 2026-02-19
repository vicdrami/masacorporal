import 'package:flutter/material.dart';
import 'package:masacorporal/models/formModel.dart';
import 'dart:async'; 
import 'form.dart';

class IMCScreen extends StatefulWidget {
  final IMCModel? imcModel;

  const IMCScreen({this.imcModel, super.key});

  @override
  State<IMCScreen> createState() => _IMCScreen();
}

class _IMCScreen extends State<IMCScreen> {
  String IMCText = "No válido";
  var heightList = [];
  var weightList = [];
  IMCModel? lastIMC;

  @override
  Widget build (BuildContext context){
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('IMC main view'),
      ),
      body: Center(
        child: Row(
          children: [
            Expanded(
              child:  Container(
                padding: EdgeInsets.all(20),
                child: Column(
                  children: [
                    if (lastIMC != null)
                      Text("Último registro: ${lastIMC!.imc}(${lastIMC!.imcPrint()})")
                    else
                      Text("No hay registros todavía."),
                    ElevatedButton(
                      style: ButtonStyle(
                        backgroundColor: WidgetStateProperty.all<Color>(Colors.green),
                        foregroundColor: WidgetStateProperty.all<Color>(Colors.white),
                      ),
                      onPressed: () async {
                        final data = await Navigator.push<IMCModel>(
                          context,
                          MaterialPageRoute(builder: (context) => FormScreen())
                        );
                        if (data != null) {
                          setState(() {
                            lastIMC = data;
                            heightList.add(data.height);
                            weightList.add(data.weight);
                          });
                        }
                      }, 
                      child: const Text("Añadir registro")
                    )
                  ],
                ),
              ),  
            ),
            Expanded(
              child: ListView(
                children: [
                  ListTile(
                    title: Text("Registros"),
                    subtitle: Text("Altura y peso"),        
                  ),
                  if (heightList.isEmpty || weightList.isEmpty)
                    Text("No hay registros todavía.")
                  else
                    for (var i = 0; i < heightList.length; i++)
                    Column(
                      children: [
                        Text("ALtura: ${heightList[i]}"),
                        Text("Peso: ${weightList[i]}")
                      ],
                    )
                ],
              ) 
            )
          ],
        ),
      ),
    );
  }
}

