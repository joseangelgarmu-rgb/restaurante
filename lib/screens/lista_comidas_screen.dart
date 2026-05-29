import 'dart:io';

import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/comida.dart';
import 'form_comida_screen.dart';

class ListaComidasScreen extends StatefulWidget {
  const ListaComidasScreen({super.key});

  @override
  State<ListaComidasScreen> createState() =>
      _ListaComidasScreenState();
}

class _ListaComidasScreenState
    extends State<ListaComidasScreen> {

  List<Comida> _comidas = [];

  @override
  void initState() {
    super.initState();
    _cargarComidas();
  }

  Future<void> _cargarComidas() async {

    final lista =
        await DatabaseHelper.instance
            .obtenerComidas();

    setState(() {
      _comidas = lista;
    });
  }

  Future<void> _eliminar(int id) async {

    await DatabaseHelper.instance
        .eliminarComida(id);

    _cargarComidas();
  }

  Future<void> _abrirFormulario({
    Comida? comida,
  }) async {

    await Navigator.push(
      context,

      MaterialPageRoute(
        builder: (context) =>
            FormComidaScreen(
          comida: comida,
        ),
      ),
    );

    _cargarComidas();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title:
            const Text('🍔 FoodieBook'),
      ),

      body: Column(
        children: [

          // HEADER
          Container(
            margin:
                const EdgeInsets.all(16),

            padding:
                const EdgeInsets.all(20),

            decoration: BoxDecoration(

              gradient:
                  const LinearGradient(
                colors: [
                  Color(0xFFFF7043),
                  Color(0xFFFFA726),
                ],
              ),

              borderRadius:
                  BorderRadius.circular(25),

              boxShadow: [
                BoxShadow(
                  color: Colors.orange
                      .withOpacity(0.3),

                  blurRadius: 12,

                  offset:
                      const Offset(0, 5),
                ),
              ],
            ),

            child: Row(
              children: [

                Container(
                  padding:
                      const EdgeInsets.all(
                    18,
                  ),

                  decoration: BoxDecoration(
                    color: Colors.white
                        .withOpacity(0.2),

                    borderRadius:
                        BorderRadius.circular(
                      20,
                    ),
                  ),

                  child: const Icon(
                    Icons.restaurant,
                    color: Colors.white,
                    size: 40,
                  ),
                ),

                const SizedBox(width: 18),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,

                    children: [

                      const Text(
                        'Tus Platillos',

                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      const SizedBox(
                        height: 6,
                      ),

                      Text(
                        '${_comidas.length} recetas guardadas 🍽️',

                        style:
                            const TextStyle(
                          color:
                              Colors.white70,

                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // LISTA
          Expanded(

            child: _comidas.isEmpty

                ? const Center(
                    child: Text(
                      'No hay platillos registrados 🍕',

                      style: TextStyle(
                        fontSize: 18,
                      ),
                    ),
                  )

                : ListView.builder(

                    itemCount:
                        _comidas.length,

                    itemBuilder:
                        (context, index) {

                      final comida =
                          _comidas[index];

                      return Card(

                        child: ListTile(

                          contentPadding:
                              const EdgeInsets
                                  .all(12),

                          leading:
                              CircleAvatar(
                            radius: 35,

                            backgroundImage:
                                comida.foto !=
                                        null
                                    ? FileImage(
                                        File(
                                          comida
                                              .foto!,
                                        ),
                                      )
                                    : null,

                            child:
                                comida.foto ==
                                        null
                                    ? const Icon(
                                        Icons
                                            .fastfood,
                                        size: 30,
                                      )
                                    : null,
                          ),

                          title: Text(
                            comida.nombre,

                            style:
                                const TextStyle(
                              fontWeight:
                                  FontWeight
                                      .bold,

                              fontSize: 18,
                            ),
                          ),

                          subtitle: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment
                                    .start,

                            children: [

                              const SizedBox(
                                height: 5,
                              ),

                              Container(
                                padding:
                                    const EdgeInsets
                                        .symmetric(
                                  horizontal:
                                      10,

                                  vertical: 4,
                                ),

                                decoration:
                                    BoxDecoration(
                                  color: Colors
                                      .orange
                                      .shade100,

                                  borderRadius:
                                      BorderRadius
                                          .circular(
                                    20,
                                  ),
                                ),

                                child: Text(
                                  comida
                                      .categoria,
                                ),
                              ),

                              const SizedBox(
                                height: 8,
                              ),

                              Row(
                                children:
                                    List.generate(
                                  comida
                                      .calificacion,

                                  (index) =>
                                      const Icon(
                                    Icons.star,
                                    color: Colors
                                        .amber,

                                    size: 18,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          trailing:
                              SizedBox(
                            width: 96,

                            child: Row(
                              mainAxisAlignment:
                                  MainAxisAlignment
                                      .end,

                              children: [

                                IconButton(
                                  icon:
                                      const Icon(
                                    Icons.edit,
                                    color: Colors
                                        .blue,
                                  ),

                                  onPressed:
                                      () {

                                    _abrirFormulario(
                                      comida:
                                          comida,
                                    );
                                  },
                                ),

                                IconButton(
                                  icon:
                                      const Icon(
                                    Icons
                                        .delete,

                                    color: Colors
                                        .red,
                                  ),

                                  onPressed:
                                      () {

                                    _eliminar(
                                      comida.id!,
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),

      floatingActionButton:
          FloatingActionButton.extended(

        onPressed: () {
          _abrirFormulario();
        },

        icon: const Icon(Icons.add),

        label:
            const Text('Agregar'),
      ),
    );
  }
}