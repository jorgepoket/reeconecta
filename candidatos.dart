// lib/screens/candidato_reg.dart

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import 'candidatos.dart';

List<Map<String, dynamic>> candidatos = [];

class CandidatoRegScreen extends StatefulWidget {
  const CandidatoRegScreen({super.key});

  @override
  State<CandidatoRegScreen> createState() => _CandidatoRegScreenState();
}

class _CandidatoRegScreenState extends State<CandidatoRegScreen> {

  final nombreController = TextEditingController();
  final edadController = TextEditingController();
  final ubicacionController = TextEditingController();
  final correoController = TextEditingController();
  final telefonoController = TextEditingController();
  final salarioController = TextEditingController();
  final habilidadController = TextEditingController();

  String estudio = "";
  String estatus = "";

  String mensaje = "";

  File? imagenINE;

  final picker = ImagePicker();

  Future seleccionarImagen() async {

    final pickedFile = await picker.pickImage(
      source: ImageSource.gallery,
    );

    if(pickedFile != null){

      setState(() {

        imagenINE = File(pickedFile.path);

      });

    }

  }

  void registrarCandidato(){

    final nombre = nombreController.text.trim();
    final correo = correoController.text.trim();
    final telefono = telefonoController.text.trim();

    final regexNombre =
    RegExp(r'^[a-zA-ZÁÉÍÓÚáéíóúñÑ ]+$');

    if(!regexNombre.hasMatch(nombre)){

      setState(() {
        mensaje = "El nombre solo acepta letras";
      });

      return;
    }

    if(!correo.contains("@")){

      setState(() {
        mensaje = "Correo inválido";
      });

      return;
    }

    if(telefono.length != 10){

      setState(() {
        mensaje = "El teléfono debe tener 10 números";
      });

      return;
    }

    if(int.parse(edadController.text) < 18){

      setState(() {
        mensaje = "Debes ser mayor de edad";
      });

      return;
    }

    candidatos.add({

      "nombre": nombreController.text,
      "edad": edadController.text,
      "ubicacion": ubicacionController.text,
      "correo": correoController.text,
      "telefono": telefonoController.text,
      "salario": salarioController.text,
      "habilidad": habilidadController.text,
      "estudio": estudio,
      "estatus": estatus,
      "imagen": imagenINE,

    });

    setState(() {

      mensaje = "Perfil registrado correctamente";

    });

    nombreController.clear();
    edadController.clear();
    ubicacionController.clear();
    correoController.clear();
    telefonoController.clear();
    salarioController.clear();
    habilidadController.clear();

    estudio = "";
    estatus = "";

    imagenINE = null;
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xFF071225),

      body: SafeArea(

        child: Center(

          child: Container(

            width: 700,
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

                      color: Color(0xFF2453FF),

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

                          "Registro Candidato",

                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 10),

                        const Text(

                          "Encuentra nuevas oportunidades laborales",

                          style: TextStyle(
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Padding(

                    padding: const EdgeInsets.all(30),

                    child: Column(

                      children: [

                        Row(

                          children: [

                            Expanded(
                              child: customInput(
                                nombreController,
                                "Nombre completo",
                              ),
                            ),

                            const SizedBox(width: 20),

                            Expanded(
                              child: customInput(
                                edadController,
                                "Edad",
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        Row(

                          children: [

                            Expanded(
                              child: customInput(
                                ubicacionController,
                                "Ubicación",
                              ),
                            ),

                            const SizedBox(width: 20),

                            Expanded(
                              child: customInput(
                                correoController,
                                "Correo electrónico",
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        Row(

                          children: [

                            Expanded(
                              child: customInput(
                                telefonoController,
                                "Teléfono",
                              ),
                            ),

                            const SizedBox(width: 20),

                            Expanded(
                              child: customInput(
                                salarioController,
                                "Salario esperado",
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        Row(

                          children: [

                            Expanded(
                              child: customInput(
                                habilidadController,
                                "Habilidad principal",
                              ),
                            ),

                            const SizedBox(width: 20),

                            Expanded(

                              child: DropdownButtonFormField(

                                value: estudio.isEmpty
                                    ? null
                                    : estudio,

                                decoration: inputDecoration(
                                  "Nivel de estudio",
                                ),

                                items: [

                                  "Secundaria",
                                  "Preparatoria",
                                  "Técnico",
                                  "Universidad",

                                ].map((e){

                                  return DropdownMenuItem(
                                    value: e,
                                    child: Text(e),
                                  );

                                }).toList(),

                                onChanged: (value){

                                  setState(() {
                                    estudio = value!;
                                  });

                                },
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        DropdownButtonFormField(

                          value: estatus.isEmpty
                              ? null
                              : estatus,

                          decoration: inputDecoration(
                            "Estatus discapacidad",
                          ),

                          items: [

                            "Sí",
                            "No",

                          ].map((e){

                            return DropdownMenuItem(
                              value: e,
                              child: Text(e),
                            );

                          }).toList(),

                          onChanged: (value){

                            setState(() {
                              estatus = value!;
                            });

                          },
                        ),

                        const SizedBox(height: 25),

                        // FOTO INE

                        GestureDetector(

                          onTap: seleccionarImagen,

                          child: Container(

                            width: double.infinity,
                            height: 180,

                            decoration: BoxDecoration(

                              color: Colors.grey.shade300,
                              borderRadius: BorderRadius.circular(20),
                            ),

                            child: imagenINE == null

                                ? const Center(

                              child: Text(
                                "Subir foto de INE",
                              ),
                            )

                                : ClipRRect(

                              borderRadius:
                              BorderRadius.circular(20),

                              child: Image.file(
                                imagenINE!,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 30),

                        SizedBox(

                          width: double.infinity,

                          child: ElevatedButton(

                            style: ElevatedButton.styleFrom(

                              backgroundColor:
                              const Color(0xFF2453FF),

                              padding:
                              const EdgeInsets.all(18),

                              shape: RoundedRectangleBorder(
                                borderRadius:
                                BorderRadius.circular(18),
                              ),
                            ),

                            onPressed: registrarCandidato,

                            child: const Text(

                              "Registrar Perfil",

                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 17,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 15),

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
                                BorderRadius.circular(18),
                              ),
                            ),

                            onPressed: (){

                              Navigator.push(

                                context,

                                MaterialPageRoute(

                                  builder: (_) =>
                                  const CandidatosScreen(),
                                ),
                              );

                            },

                            child: const Text(

                              "Revisar perfiles",

                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 17,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        Text(

                          mensaje,

                          style: TextStyle(

                            color: mensaje.contains("correctamente")
                                ? Colors.green
                                : Colors.red,

                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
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

      decoration: inputDecoration(label),
    );
  }

  InputDecoration inputDecoration(String label){

    return InputDecoration(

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
    );
  }
}