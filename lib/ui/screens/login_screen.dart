import 'package:flutter/material.dart';
import 'package:paisesgui/data/repositories/paises_repository.dart';
import 'package:paisesgui/domain/entities/continente.dart';
import 'package:paisesgui/ui/screens/paises_screen.dart';
// Importamos la pantalla a la que navegaremos (ajusta el nombre del fichero si es otro)
import 'package:paisesgui/ui/screens/continentes_screen.dart';

// Widget con estado para poder usar el formulario
class loginScreen extends StatefulWidget {
  const loginScreen({super.key});

  @override
  State<loginScreen> createState() => _loginScreenState();
}

class _loginScreenState extends State<loginScreen> {
  // Referencia al repositorio, de donde obtendremos la lista de continentes
  final PaisesRepository _repository = PaisesRepository();

  // Clave global para identificar el formulario y poder validarlo
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // Controladores para acceder al texto de cada campo
  final TextEditingController _controladorCorreo = TextEditingController();
  final TextEditingController _controladorPassword = TextEditingController();

  // Credenciales específicas que se consideran válidas
  final String _correoValido = 'julen@gmail.com';
  final String _passwordValida = 'Qwerty123';

  @override
  void dispose() {
    // Liberamos los controladores cuando el widget se elimina
    _controladorCorreo.dispose();
    _controladorPassword.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Card(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 30),
                // El formulario envuelve a la columna y recibe la clave
                child: Form(
                  key: _formKey,
                  child: Column(
                    spacing: 20,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text(
                        'Iniciar Sesión',
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextFormField(
                        controller: _controladorCorreo,
                        keyboardType: TextInputType.text,
                        validator: (value) {
                          if (value?.isEmpty ?? true) {
                            return 'No puede estar vacío';
                          }
                          // Expresión regular para validar un correo electrónico
                          final regexCorreo = RegExp(
                            r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                          );
                          if (!regexCorreo.hasMatch(value ?? "")) {
                            return 'La dirección de correo no es válida';
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          icon: const Icon(Icons.email),
                          hintText: 'Correo electrónico',
                          labelText: 'Correo electrónico',
                        ),
                      ),
                      TextFormField(
                        controller: _controladorPassword,
                        keyboardType: TextInputType.text,
                        obscureText: true,
                        validator: (value) {
                          if (value?.isEmpty ?? true) {
                            return 'No puede estar vacío';
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          icon: const Icon(Icons.lock),
                          hintText: 'Contraseña',
                          labelText: 'Contraseña',
                        ),
                      ),
                      ElevatedButton(
                        // Para hacer el boton más cuadrado (no encontraba otra forma)
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: () {
                          if (_formKey.currentState?.validate() ?? false) {
                            if (_controladorCorreo.text == _correoValido &&
                                _controladorPassword.text == _passwordValida) {
                              Navigator.push<void>(
                                context,
                                MaterialPageRoute<void>(
                                  builder: (BuildContext context) =>
                                      ContinentesScreen(),
                                ),
                              );
                            } else {
                              showDialog(
                                context: context,
                                builder: (context) {
                                  return AlertDialog(
                                    title: const Text('Error'),
                                    content: const Text(
                                      'El usuario o la contraseña son incorrectas',
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () {
                                          Navigator.pop(context);
                                        },
                                        child: const Text('Volver'),
                                      ),
                                      TextButton(
                                        onPressed: () {
                                          _controladorCorreo.text = _correoValido;
                                          _controladorPassword.text =  _passwordValida;
                                          Navigator.pop(context);
                                        },
                                        child: const Text('Rellenar usuario'),
                                      ),
                                    ],
                                  );
                                },
                              );
                            }
                          }
                        },
                        child: const Text('Iniciar sesión'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
