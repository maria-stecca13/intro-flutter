import 'package:flutter/material.dart';
import 'package:intro_flutter/pages/components/custom_card.dart';
import 'package:intro_flutter/pages/exemplo/simple_change_notifier_example.dart';
import 'package:intro_flutter/pages/gps-page.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home Screen'),
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children:[
            Expanded(
              child: ListView(
                children:[
                  CustomCard(
                    title: 'Counter Screen',
                    description: 'Exemplo Contador',
                    icon: Icons.add_circle_outline,
                    destination: SimpleChangeNotifierExample(),
                  ),
                  CustomCard(
                    title: 'GPS',
                    description: 'Sistema de posicionamento global',
                    icon: Icons.location_on,
                    destination: GpsPage(),
                  ),

                ],
              )    ,  
                     ),
            
          ],
        ),
      ),
      );







    
  }}