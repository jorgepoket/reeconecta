import 'package:flutter/material.dart';
                                          empresa['nombre'],
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 24,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),

                                        const SizedBox(height: 5),

                                        Text(
                                          empresa['sector'],
                                          style: const TextStyle(
                                            color: Colors.white,
                                          ),
                                        ),

                                        const SizedBox(height: 5),

                                        Text(
                                          empresa['direccion'],
                                          style: const TextStyle(
                                            color: Colors.white70,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(20),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [

                                  Text('📧 ${empresa['correo']}'),
                                  const SizedBox(height: 10),
                                  Text('📞 ${empresa['telefono']}'),
                                  const SizedBox(height: 10),
                                  Text('💲 ${empresa['salario']}'),
                                  const SizedBox(height: 10),
                                  Text('💼 ${empresa['puestos']}'),
                                  const SizedBox(height: 10),
                                  Text('🚌 ${empresa['rutas']}'),

                                  const SizedBox(height: 20),

                                  Row(
                                    children: [

                                      Expanded(
                                        child: ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: const Color(0xFF2453FF),
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(18),
                                            ),
                                          ),
                                          onPressed: () {},
                                          child: const Text('Llamar'),
                                        ),
                                      ),

                                      const SizedBox(width: 10),

                                      Expanded(
                                        child: ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: const Color(0xFF00B39F),
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(18),
                                            ),
                                          ),
                                          onPressed: () {},
                                          child: const Text('Ruta'),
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