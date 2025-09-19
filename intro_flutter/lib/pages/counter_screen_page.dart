import 'package:flutter/material.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  int _counter = 0;
  String _message = 'Toque nos botões para alterar o contador';
  Color _counterColor = Colors.blue;

  void _incrementCounter() {
    setState(() {
      // atualiza o estado do widget
      _counter++; // poderia ser +1
    });
  }

  void _decrementCounter() {
    setState(() {
      // atualiza o estado do widget
      _counter--; // poderia ser -1
    });
  }

  void _resetCounter() {
    setState(() {
      // atualiza o estado do widget
      _counter = 0; // reseta o contador
      _message = 'Contador resetado'; // mensagem de reset
      _counterColor =
          const Color.fromARGB(255, 100, 128, 151); // reseta a cor do contador
    });
  }

  void _updateMessage() {
    if (_counter == 0) {
      _message = 'contador zerado';
    } else if (_counter > 0) {
      _message = 'contador positivo ${_counter}';
    } else {
      _message = 'contador negativo ${_counter}';
    }
  }

  void _updateCounterColor() {
    if (_counter > 0) {
      _counterColor = Colors.green; // cor verde para positivo
    } else if (_counter < 0) {
      _counterColor = Colors.red; // cor vermelha para negativo
    } else {
      _counterColor = Colors.blue; // cor azul
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('Contador Interativo'),
          backgroundColor: Colors.purpleAccent,
        ),
        body: Center(
            child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                          color: _counterColor.withAlpha(1),
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: _counterColor, width: 2)),
                      child: Column(
                        children: [
                          // o colchete é da lista
                          const Text('Valor do Contador:',
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.w500)),
                          const SizedBox(
                            height: 10,
                          ),
                          Text(
                            '$_counter',
                            style: TextStyle(
                                fontSize: 48,
                                fontWeight: FontWeight.bold,
                                color: _counterColor),
                          ), // usa {} se for fazer por exemplo uma conta
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Text(
                      _message,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey.shade700,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(
                      height: 40
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ElevatedButton.icon(onPressed: _decrementCounter, label: Text('Diminuir',
                        ),),
                      ],
                    ),
                  ],
                ))));
  }
}
