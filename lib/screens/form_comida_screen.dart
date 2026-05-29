import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../database/database_helper.dart';
import '../models/comida.dart';

class FormComidaScreen extends StatefulWidget {
  final Comida? comida;

  const FormComidaScreen({super.key, this.comida});

  @override
  State<FormComidaScreen> createState() =>
      _FormComidaScreenState();
}

class _FormComidaScreenState
    extends State<FormComidaScreen> {

  final _formKey = GlobalKey<FormState>();

  late TextEditingController _nombreController;
  late TextEditingController _descripcionController;

  String _categoria = 'Hamburguesa';
  int _calificacion = 5;

  String? _foto;

  bool get _editando => widget.comida != null;

  final List<String> categorias = [
    'Hamburguesa',
    'Pizza',
    'Sushi',
    'Tacos',
    'Postre',
    'Bebida',
    'Ensalada',
    'Pasta',
    'Mariscos',
    'Comida Mexicana',
    'Comida Japonesa',
    'Comida Italiana',
  ];

  @override
  void initState() {
    super.initState();

    _nombreController = TextEditingController(
      text: _editando ? widget.comida!.nombre : '',
    );

    _descripcionController = TextEditingController(
      text: _editando
          ? widget.comida!.descripcion
          : '',
    );

    if (_editando) {
      _categoria = widget.comida!.categoria;
      _calificacion =
          widget.comida!.calificacion;
      _foto = widget.comida!.foto;
    }
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _descripcionController.dispose();
    super.dispose();
  }

  Future<void> _seleccionarImagen() async {

    final picker = ImagePicker();

    final opcion =
        await showModalBottomSheet<ImageSource>(

      context: context,

      builder: (context) => SafeArea(
        child: Wrap(
          children: [

            ListTile(
              leading:
                  const Icon(Icons.camera_alt),

              title:
                  const Text('Tomar Foto'),

              onTap: () {
                Navigator.pop(
                  context,
                  ImageSource.camera,
                );
              },
            ),

            ListTile(
              leading:
                  const Icon(Icons.photo_library),

              title: const Text(
                'Elegir de Galería',
              ),

              onTap: () {
                Navigator.pop(
                  context,
                  ImageSource.gallery,
                );
              },
            ),
          ],
        ),
      ),
    );

    if (opcion == null) return;

    final imagen = await picker.pickImage(
      source: opcion,
      imageQuality: 75,
    );

    if (imagen != null) {
      setState(() {
        _foto = imagen.path;
      });
    }
  }

  Future<void> _guardar() async {

    if (!_formKey.currentState!.validate()) {
      return;
    }

    final comida = Comida(
      id: _editando
          ? widget.comida!.id
          : null,

      nombre:
          _nombreController.text.trim(),

      categoria: _categoria,

      descripcion:
          _descripcionController.text.trim(),

      calificacion: _calificacion,

      foto: _foto,
    );

    if (_editando) {

      await DatabaseHelper.instance
          .actualizarComida(comida);

    } else {

      await DatabaseHelper.instance
          .insertarComida(comida);
    }

    if (mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text(
          _editando
              ? 'Editar Platillo 🍽️'
              : 'Nuevo Platillo 🍔',
        ),
      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(20),

        child: Form(
          key: _formKey,

          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [

              // FOTO
              Center(
                child: GestureDetector(
                  onTap: _seleccionarImagen,

                  child: Stack(
                    children: [

                      CircleAvatar(
                        radius: 70,

                        backgroundColor:
                            Colors.orange.shade100,

                        backgroundImage:
                            _foto != null
                                ? FileImage(
                                    File(_foto!),
                                  )
                                : null,

                        child: _foto == null
                            ? const Icon(
                                Icons.fastfood,
                                size: 50,
                                color:
                                    Colors.deepOrange,
                              )
                            : null,
                      ),

                      Positioned(
                        bottom: 0,
                        right: 0,

                        child: Container(
                          padding:
                              const EdgeInsets.all(8),

                          decoration: BoxDecoration(
                            color: Colors.deepOrange,
                            borderRadius:
                                BorderRadius.circular(
                              50,
                            ),
                          ),

                          child: const Icon(
                            Icons.camera_alt,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // NOMBRE
              TextFormField(
                controller: _nombreController,

                decoration:
                    const InputDecoration(
                  labelText:
                      'Nombre del Platillo',

                  prefixIcon: Icon(
                    Icons.restaurant_menu,
                  ),
                ),

                validator: (value) {

                  if (value == null ||
                      value.isEmpty) {

                    return 'Ingresa el nombre';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 20),

              // SUBTITULO
              const Text(
                'Tipo de comida',

                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),

              const SizedBox(height: 10),

              // CATEGORIA
              DropdownButtonFormField<String>(
                value: _categoria,

                decoration:
                    const InputDecoration(
                  prefixIcon:
                      Icon(Icons.fastfood),
                ),

                items: categorias.map((categoria) {

                  return DropdownMenuItem(
                    value: categoria,
                    child: Text(categoria),
                  );

                }).toList(),

                onChanged: (value) {

                  setState(() {
                    _categoria = value!;
                  });
                },
              ),

              const SizedBox(height: 20),

              // DESCRIPCION
              TextFormField(
                controller:
                    _descripcionController,

                maxLines: 4,

                decoration:
                    const InputDecoration(
                  labelText: 'Descripción',
                  alignLabelWithHint: true,
                  prefixIcon:
                      Icon(Icons.description),
                ),
              ),

              const SizedBox(height: 25),

              // CALIFICACION
              const Text(
                'Calificación',

                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),

              Slider(
                value:
                    _calificacion.toDouble(),

                min: 1,
                max: 5,
                divisions: 4,

                activeColor:
                    Colors.deepOrange,

                label: '$_calificacion',

                onChanged: (value) {

                  setState(() {
                    _calificacion =
                        value.toInt();
                  });
                },
              ),

              Center(
                child: Text(
                  '$_calificacion ⭐',

                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight:
                        FontWeight.bold,
                    color: Colors.deepOrange,
                  ),
                ),
              ),

              const SizedBox(height: 35),

              // BOTON
              SizedBox(
                width: double.infinity,

                child: ElevatedButton.icon(
                  onPressed: _guardar,

                  icon: const Icon(
                    Icons.save,
                  ),

                  label: Text(
                    _editando
                        ? 'Guardar Cambios'
                        : 'Agregar Platillo',
                  ),

                  style:
                      ElevatedButton.styleFrom(
                    padding:
                        const EdgeInsets.symmetric(
                      vertical: 18,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}