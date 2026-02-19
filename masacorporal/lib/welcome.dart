import 'package:flutter/material.dart';
import 'dart:async'; 
import 'imc.dart';


class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreen();
}

class _WelcomeScreen extends State<WelcomeScreen> {
  int seconds = 5;
  late Timer timer;

  void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(seconds: 1), _onTick);
  }

  void _onTick(Timer timer) {
    if (seconds > 0){
      setState(() {
        seconds--;
      });
    } else {
      timer.cancel();
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => IMCScreen())
      );
    }
  }

  @override
  Widget build (BuildContext context){
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('WelcomeScreem'),
      ),
      body: Center(
        child: Column(
          children: [
            Icon(Icons.pan_tool),
            Text("¡Bienvenido Amigo!"),
            ElevatedButton(
              style: ButtonStyle(
                backgroundColor: WidgetStateProperty.all<Color>(Colors.green),
                foregroundColor: WidgetStateProperty.all<Color>(Colors.white),
              ),
              onPressed:() {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => IMCScreen())
                );
              }, 
              child: const Text("IMC Screen")
            )
          ],
        ),
      ),
    );
  }
}