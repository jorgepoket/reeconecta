// lib/screens/candidatos.dart

import 'dart:io';

import 'package:flutter/material.dart';

import 'candidato_reg.dart';

class CandidatosScreen extends StatefulWidget {
  const CandidatosScreen({super.key});

  @override
  State<CandidatosScreen> createState() =>
      _CandidatosScreenState();
}

class _CandidatosScreenState
    extends State<CandidatosScreen> {

  String busqueda = "";

  @override
  Widget build(BuildContext context) {

    final filtrados = candidatos.where((candidato){

      return candidato["nombre"]
          .toLowerCase()
          .contains(busqueda.toLowerCase());

    }).toList();

    return Scaffold(

      backgroundColor: const Color(0xFF071225),

      body: SafeArea(

        child: Center(

          child: Container(

            width: 430,

            decoration: BoxDecoration(
              color: const Color(0xFFF4F4F4),
              borderRadius: BorderRadius.circular(35),
            ),

            child: Column(

              children: [

                // HEADER

                Container(

                  padding: const EdgeInsets.all(25),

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

                      const CircleAvatar(
                        radius: 28,
                        backgroundColor: Colors.white,
                      ),

                      const SizedBox(height: 10),

                      const Text(

                        "Candidatos",

                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 5),

                      const Text(

                        "Perfiles registrados",

                        style: TextStyle(
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),

                // BUSCADOR

                Padding(

                  padding: const EdgeInsets.all(20),

                  child: TextField(

                    onChanged: (value){

                      setState(() {
                        busqueda = value;
                      });

                    },

                    decoration: InputDecoration(

                      hintText: "Buscar candidato...",

                      filled: true,
                      fillColor: Colors.white,

                      prefixIcon: const Icon(Icons.search),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(18),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),

                // LISTA

                Expanded(

                  child: filtrados.isEmpty

                      ? const Center(
                    child: Text(
                      "No hay candidatos registrados",
                    ),
                  )

                      : ListView.builder(

                    padding: const EdgeInsets.all(20),

                    itemCount: filtrados.length,

                    itemBuilder: (context, index){

                      final candidato = filtrados[index];

                      return Container(

                        margin: const EdgeInsets.only(bottom: 20),

                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(28),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(.08),
                              blurRadius: 15,
                            ),
                          ],
                        ),

                        child: Column(

                          children: [

                            // TOP

                            Container(

                              padding: const EdgeInsets.all(20),

                              decoration: const BoxDecoration(

                                color: Color(0xFF3F4A63),

                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(28),
                                  topRight: Radius.circular(28),
                                ),
                              ),

                              child: Row(

                                children: [

                                  candidato["imagen"] != null

                                      ? ClipRRect(

                                    borderRadius:
                                    BorderRadius.circular(18),

                                    child: Image.file(

                                      candidato["imagen"]
                                      as File,

                                      width: 70,
                                      height: 70,
                                      fit: BoxFit.cover,
                                    ),
                                  )

                                      : Container(

                                    width: 70,
                                    height: 70,

                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius:
                                      BorderRadius.circular(18),
                                    ),
                                  ),

                                  const SizedBox(width: 15),

                                  Expanded(

                                    child: Column(

                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,

                                      children: [

                                        Text(

                                          candidato["nombre"],

                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 22,
                                            fontWeight:
                                            FontWeight.bold,
                                          ),
                                        ),

                                        const SizedBox(height: 5),

                                        Text(

                                          "${candidato["edad"]} años",

                                          style: const TextStyle(
                                            color: Colors.white70,
                                          ),
                                        ),

                                        const SizedBox(height: 5),

                                        Text(

                                          candidato["ubicacion"],

                                          style: const TextStyle(
                                            color: Colors.white70,
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),

                            // BODY

                            Padding(

                              padding: const EdgeInsets.all(20),

                              child: Column(

                                crossAxisAlignment:
                                CrossAxisAlignment.start,

                                children: [

                                  Text(
                                    "📧 ${candidato["correo"]}",
                                  ),

                                  const SizedBox(height: 10),

                                  Text(
                                    "📞 ${candidato["telefono"]}",
                                  ),

                                  const SizedBox(height: 10),

                                  Text(
                                    "💲 ${candidato["salario"]}",
                                  ),

                                  const SizedBox(height: 10),

                                  Text(
                                    "🎯 ${candidato["habilidad"]}",
                                  ),

                                  const SizedBox(height: 10),

                                  Text(
                                    "🎓 ${candidato["estudio"]}",
                                  ),

                                  const SizedBox(height: 10),

                                  Text(
                                    "♿ ${candidato["estatus"]}",
                                  ),

                                  const SizedBox(height: 20),

                                  Container(

                                    padding:
                                    const EdgeInsets.all(18),

                                    decoration: BoxDecoration(
                                      color:
                                      const Color(0xFFEEF7F7),

                                      borderRadius:
                                      BorderRadius.circular(18),
                                    ),

                                    child: const Text(
                                      "Candidato registrado en Reconecta.",
                                    ),
                                  ),

                                  const SizedBox(height: 20),

                                  Row(

                                    children: [

                                      Expanded(

                                        child: ElevatedButton(

                                          style:
                                          ElevatedButton.styleFrom(

                                            backgroundColor:
                                            const Color(0xFF2453FF),

                                            padding:
                                            const EdgeInsets.all(16),

                                            shape:
                                            RoundedRectangleBorder(

                                              borderRadius:
                                              BorderRadius.circular(18),
                                            ),
                                          ),

                                          onPressed: (){},

                                          child: const Text(
                                            "Contactar",
                                            style: TextStyle(
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ),

                                      const SizedBox(width: 10),

                                      Expanded(

                                        child: ElevatedButton(

                                          style:
                                          ElevatedButton.styleFrom(

                                            backgroundColor:
                                            const Color(0xFF00A693),

                                            padding:
                                            const EdgeInsets.all(16),

                                            shape:
                                            RoundedRectangleBorder(

                                              borderRadius:
                                              BorderRadius.circular(18),
                                            ),
                                          ),

                                          onPressed: (){},

                                          child: const Text(
                                            "Ver Perfil",
                                            style: TextStyle(
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
                      );
                    },
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}