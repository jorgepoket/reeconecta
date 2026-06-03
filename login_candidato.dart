// lib/screens/login_candidato.dart

import 'package:flutter/material.dart';

import 'candidato_reg.dart';
import 'menu.dart';

class LoginCandidatoScreen extends StatefulWidget {
  const LoginCandidatoScreen({super.key});

  @override
  State<LoginCandidatoScreen> createState() =>
      _LoginCandidatoScreenState();
}

class _LoginCandidatoScreenState
    extends State<LoginCandidatoScreen> {

  final nombreController = TextEditingController();
  final correoController = TextEditingController();
  final telefonoController = TextEditingController();

  String mensaje = "";

  void iniciarSesion(){

    final nombre = nombreController.text.trim();
    final correo = correoController.text.trim();
    final telefono = telefonoController.text.trim();

    final candidatoEncontrado =
    candidatos.any((candidato){

      return candidato["nombre"] == nombre &&
          candidato["correo"] == correo &&
          candidato["telefono"] == telefono;

    });

    if(candidatoEncontrado){

      setState(() {

        mensaje = "Inicio de sesión correcto";

      });

      Future.delayed(
        const Duration(seconds: 1),
            (){

          Navigator.pushReplacement(

            context,

            MaterialPageRoute(
              builder: (_) => const MenuScreen(),
            ),
          );

        },
      );

    }else{

      setState(() {

        mensaje = "Datos incorrectos";

      });

    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xFF071225),

      body: SafeArea(

        child: Center(

          child: Container(

            width: 500,
            margin: const EdgeInsets.all(20),

            decoration: BoxDecoration(
              color: const Color(0xFFF4F4F4),
              borderRadius: BorderRadius.circular(35),
            ),

            child: SingleChildScrollView(

              child: Column(

                children: [

                  // HEADER

                  Container(

                    padding: const EdgeInsets.all(30),

                    decoration: const BoxDecoration(

                      color: Color(0xFF00B39F),

                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(35),
                        topRight: Radius.circular(35),
                      ),
                    ),

                    child: Column(

                      children: [

                        Row(

                          children: [

                            IconButton(

                              onPressed: (){
                                Navigator.pop(context);
                              },

                              icon: const Icon(
                                Icons.arrow_back,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 10),

                        const Text(

                          "Login Candidato",

                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 10),

                        const Text(

                          "Ingresa con los datos registrados",

                          style: TextStyle(
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // FORMULARIO

                  Padding(

                    padding: const EdgeInsets.all(35),

                    child: Column(

                      children: [

                        customInput(
                          nombreController,
                          "Nombre",
                        ),

                        const SizedBox(height: 20),

                        customInput(
                          correoController,
                          "Correo",
                        ),

                        const SizedBox(height: 20),

                        customInput(
                          telefonoController,
                          "Teléfono",
                        ),

                        const SizedBox(height: 30),

                        SizedBox(

                          width: double.infinity,

                          child: ElevatedButton(

                            style: ElevatedButton.styleFrom(

                              backgroundColor:
                              const Color(0xFF00B39F),

                              padding:
                              const EdgeInsets.all(18),

                              shape: RoundedRectangleBorder(
                                borderRadius:
                                BorderRadius.circular(16),
                              ),
                            ),

                            onPressed: iniciarSesion,

                            child: const Text(

                              "Ingresar",

                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 25),

                        Text(

                          mensaje,

                          style: TextStyle(

                            color: mensaje ==
                                "Inicio de sesión correcto"

                                ? Colors.green
                                : Colors.red,

                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget customInput(
      TextEditingController controller,
      String label,
      ){

    return TextField(

      controller: controller,

      decoration: InputDecoration(

        labelText: label,

        filled: true,
        fillColor: Colors.white,

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),

          borderSide: const BorderSide(
            color: Color(0xFF00B39F),
            width: 2,
          ),
        ),
      ),
    );
  }
}