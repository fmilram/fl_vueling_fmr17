// ignore_for_file: file_names

import 'package:fl_iberia_fmr17/screens/ListviewScreen_fmr17.dart';
import 'package:flutter/material.dart';
import 'package:fl_iberia_fmr17/widgets/custom_text_form_field_fmr17.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final Map<String, String> formValues = {
    'nombre': '',
    'apellidos': '',
    'email': '',
    'password': '',
    'role': 'usuario',
  };

  bool isAdult = false;
  bool acceptTerms = false;
  bool acceptMarketing = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(
                    Icons.arrow_back,
                    color: Color.fromARGB(255, 0, 0, 0),
                    size: 40,
                  ),
                  Image.asset(
                    'assets/images/logovueling2.png',
                    width: 200,
                    height: 200,
                  ),
                ],
              ),

              // Formulario
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      const SizedBox(height: 15),
                      CustomTextFormField(
                        hintText: 'Nombre',
                        labelText: 'Nombre',
                        formProperty: 'nombre',
                        formValues: formValues,
                      ),
                      const SizedBox(height: 15),

                      CustomTextFormField(
                        hintText: 'Apellidos',
                        labelText: 'Apellidos',
                        formProperty: 'apellidos',
                        formValues: formValues,
                      ),

                      const SizedBox(height: 20),
                      CustomTextFormField(
                        hintText: 'Email',
                        labelText: 'Email',
                        formProperty: 'email',
                        formValues: formValues,
                      ),
                      const SizedBox(height: 15),
                      CustomTextFormField(
                        hintText: 'Contraseña',
                        labelText: 'Contraseña',
                        formProperty: 'password',
                        formValues: formValues,
                        icon: Icons.remove_red_eye,
                        obscureText: true,
                      ),
                      const SizedBox(height: 15),

                      CheckboxListTile(
                        value: acceptTerms,
                        onChanged: (val) {
                          setState(() {
                            acceptTerms = val ?? false;
                          });
                        },
                        title: const Text(
                          'Acepto los términos y condiciones y la política de privacidad de Vueling',
                        ),
                        controlAffinity: ListTileControlAffinity.leading,
                      ),

                      const SizedBox(height: 20),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            print(formValues);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(
                              255,
                              255,
                              230,
                              0,
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color.fromARGB(
                                255,
                                255,
                                230,
                                0,
                              ),
                            ),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const ListviewScreen(),
                                ),
                              );
                            },
                            child: const Text(
                              'DARME DE ALTA',
                              style: TextStyle(
                                fontSize: 16,
                                color: Color.fromARGB(255, 0, 0, 0),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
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
