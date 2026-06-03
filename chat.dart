// lib/screens/chat.dart

import 'package:flutter/material.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {

  final mensajeController = TextEditingController();

  bool empresaLogeada = false;
  bool candidatoLogeado = false;

  List<Map<String, String>> mensajes = [];

  @override
  void initState() {

    super.initState();

    verificarSesion();
  }

  void verificarSesion(){

    // CAMBIAR A TRUE CUANDO INICIEN SESIÓN

    empresaLogeada = true;
    candidatoLogeado = true;

    setState(() {});
  }

  void enviarMensaje(){

    if(mensajeController.text.trim().isEmpty){
      return;
    }

    mensajes.add({

      "mensaje": mensajeController.text,
      "tipo": empresaLogeada
          ? "empresa"
          : "candidato"

    });

    mensajeController.clear();

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {

    bool puedeEntrar =
        empresaLogeada || candidatoLogeado;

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

                  child: Row(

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

                      const SizedBox(width: 10),

                      const Column(

                        crossAxisAlignment:
                        CrossAxisAlignment.start,

                        children: [

                          Text(

                            "Chat Reconecta",

                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 4),

                          Text(

                            "Empresas y candidatos",

                            style: TextStyle(
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),

                // SI NO HA INICIADO SESIÓN

                if(!puedeEntrar)

                  Expanded(

                    child: Center(

                      child: Padding(

                        padding:
                        const EdgeInsets.all(30),

                        child: Column(

                          mainAxisAlignment:
                          MainAxisAlignment.center,

                          children: [

                            const Icon(
                              Icons.lock,
                              size: 80,
                              color: Colors.grey,
                            ),

                            const SizedBox(height: 20),

                            const Text(

                              "Debes iniciar sesión primero",

                              textAlign: TextAlign.center,

                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 15),

                            const Text(

                              "Inicia sesión como empresa o candidato para usar el chat.",

                              textAlign: TextAlign.center,

                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 15,
                              ),
                            ),

                            const SizedBox(height: 30),

                            ElevatedButton(

                              style:
                              ElevatedButton.styleFrom(

                                backgroundColor:
                                const Color(0xFF2453FF),

                                padding:
                                const EdgeInsets.symmetric(
                                  horizontal: 35,
                                  vertical: 18,
                                ),

                                shape:
                                RoundedRectangleBorder(

                                  borderRadius:
                                  BorderRadius.circular(16),
                                ),
                              ),

                              onPressed: (){

                              },

                              child: const Text(

                                "Iniciar Sesión",

                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight:
                                  FontWeight.bold,
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),

                // CHAT

                if(puedeEntrar)

                  Expanded(

                    child: Column(

                      children: [

                        Expanded(

                          child: ListView.builder(

                            padding:
                            const EdgeInsets.all(20),

                            itemCount: mensajes.length,

                            itemBuilder: (context, index){

                              final mensaje =
                              mensajes[index];

                              final esEmpresa =
                                  mensaje["tipo"] ==
                                      "empresa";

                              return Align(

                                alignment: esEmpresa

                                    ? Alignment.centerRight
                                    : Alignment.centerLeft,

                                child: Container(

                                  margin:
                                  const EdgeInsets.only(
                                      bottom: 15),

                                  padding:
                                  const EdgeInsets.all(15),

                                  decoration: BoxDecoration(

                                    color: esEmpresa

                                        ? const Color(
                                        0xFF2453FF)

                                        : const Color(
                                        0xFF00B39F),

                                    borderRadius:
                                    BorderRadius.circular(
                                        18),
                                  ),

                                  child: Text(

                                    mensaje["mensaje"]!,

                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 15,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),

                        // INPUT

                        Container(

                          padding:
                          const EdgeInsets.all(15),

                          child: Row(

                            children: [

                              Expanded(

                                child: TextField(

                                  controller:
                                  mensajeController,

                                  decoration:
                                  InputDecoration(

                                    hintText:
                                    "Escribe un mensaje...",

                                    filled: true,
                                    fillColor: Colors.white,

                                    border:
                                    OutlineInputBorder(

                                      borderRadius:
                                      BorderRadius.circular(
                                          18),

                                      borderSide:
                                      BorderSide.none,
                                    ),
                                  ),
                                ),
                              ),

                              const SizedBox(width: 10),

                              GestureDetector(

                                onTap: enviarMensaje,

                                child: Container(

                                  padding:
                                  const EdgeInsets.all(16),

                                  decoration:
                                  const BoxDecoration(

                                    color:
                                    Color(0xFF2453FF),

                                    shape: BoxShape.circle,
                                  ),

                                  child: const Icon(

                                    Icons.send,
                                    color: Colors.white,
                                  ),
                                ),
                              )
                            ],
                          ),
                        )
                      ],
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