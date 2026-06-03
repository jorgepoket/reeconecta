import 'package:flutter/material.dart';
                    child: Column(
                      children: [

                        customInput(nombreController, 'Nombre Empresa'),
                        customInput(sectorController, 'Sector'),
                        customInput(direccionController, 'Dirección'),
                        customInput(correoController, 'Correo RH'),
                        customInput(telefonoController, 'Teléfono RH'),
                        customInput(salarioController, 'Salario'),
                        customInput(puestosController, 'Puestos disponibles'),
                        customInput(rutasController, 'Rutas transporte'),

                        const SizedBox(height: 20),

                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF2453FF),
                            minimumSize: const Size(double.infinity, 55),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          onPressed: registrarEmpresa,
                          child: const Text(
                            'Registrar Empresa',
                            style: TextStyle(fontSize: 18),
                          ),
                        ),

                        const SizedBox(height: 15),

                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF00B39F),
                            minimumSize: const Size(double.infinity, 55),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const EmpresasScreen(),
                              ),
                            );
                          },
                          child: const Text(
                            'Ver Empresas',
                            style: TextStyle(fontSize: 18),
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

  Widget customInput(TextEditingController controller, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
      ),
    );
  }
}