// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'AlertScreen_fmr17.dart';
import 'OrganizaviajeScreen_fmr17.dart';
import 'EspaciosScreen_fmr17.dart';

class ListviewScreen extends StatelessWidget {
  const ListviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: const Color.fromARGB(255, 255, 255, 255),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(30),
                    ),
                  ),
                  child: ListView(
                    padding: const EdgeInsets.all(20),
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: const [
                          Text(
                            'Más opciones',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                              color: Colors.black87,
                            ),
                          ),
                          SizedBox(width: 250),
                          Icon(
                            Icons.account_circle_outlined,
                            color: Color.fromARGB(255, 117, 117, 117),
                            size: 40,
                          ),
                        ],
                      ),
                      SizedBox(height: 25),

                      Row(
                        children: [
                          Icon(
                            Icons.apartment,
                            color: Color.fromARGB(255, 0, 0, 0),
                            size: 40,
                          ),
                          _optionButton(
                            context,
                            text: 'RESERVAS',
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => AlertScreen(),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Icon(
                            Icons.drive_eta,
                            color: Color.fromARGB(255, 0, 0, 0),
                            size: 40,
                          ),
                          _optionButton(
                            context,
                            text: 'ATRACCIONES TURÍSTICAS',
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => OrganizaviajeScreen(),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Icon(
                            Icons.account_balance,
                            color: Color.fromARGB(255, 0, 0, 0),
                            size: 40,
                          ),
                          _optionButton(
                            context,
                            text: 'ESPACIOS CULTURALES',
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => EspaciosScreen(),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _optionButton(
    BuildContext context, {
    required String text,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(15),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 255, 255, 255),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                text,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}
