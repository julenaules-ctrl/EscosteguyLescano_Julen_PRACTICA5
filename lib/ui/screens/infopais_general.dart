import 'package:flutter/material.dart';
import 'package:paisesgui/config/config.dart';
import 'package:paisesgui/data/repositories/paises_repository.dart';
import 'package:paisesgui/domain/entities/pais.dart';
import 'package:paisesgui/domain/entities/pais.dart';
import 'package:paisesgui/ui/widgets/my_circular_progress_indicator.dart';

class InfoPaisGeneral extends StatelessWidget {
  final String nombrePais;
  InfoPaisGeneral({super.key, required this.nombrePais});

  // Referencia al repositorio, de donde obtendremos la lista de continentes
  final PaisesRepository _repository = PaisesRepository(Config.urlApi);

  @override
  Widget build(BuildContext context) {
    // Recogemos el país del repositorio
    Future<Pais?> pais = _repository.infoPais(nombrePais);

    // TO-DO
    // Añadir la información siguiente sobre el país:
    // Imagen, nombre, capital y descripción, de forma similar a como se muestra en el enunciado

    // Podéis utilizar los widgets y contenedores que consideréis oportunos (Containers, SingleChildScrollView, Columns, etc)
    // Debéis tener en cuenta no sobrepasar los límites y dibujar fuera del espacio disponible
    // Para comprobar que no os salís, podéis probar a girar el dispositivo (si lo estáis haciendo sobre Android)

    return Scaffold(
      appBar: AppBar(title: Text('Información General')),
      body: FutureBuilder<Pais?>(
        future: pais,
        builder: (BuildContext context, AsyncSnapshot<Pais?> snapshot) {
          final Pais? pais = snapshot.data;
          if (snapshot.connectionState != ConnectionState.done) {
            return const MyCircularProgressIndicator();
          }
          return SingleChildScrollView(
            child: Container(
              margin: const EdgeInsets.only(
                top: 15.0,
                left: 20.0,
                right: 20.0,
                bottom: 40.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start, // eje horizontal
                children: [
                  Padding(
                    padding: const EdgeInsets.all(.0),
                    child: Image.network(pais?.imagen ?? ''),
                  ),
                  Row(
                    children: [
                      Text(
                        pais?.nombre ?? '',
                        style: const TextStyle(fontSize: 25),
                        textAlign: TextAlign.left,
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 10, bottom: 30),
                    child: Text(
                      "Capital: ${pais?.capital ?? ''}",
                      style: const TextStyle(fontSize: 15),
                      textAlign: TextAlign.left,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Text(
                      pais?.descripcion ?? "",
                      style: Theme.of(context).textTheme.bodySmall,
                      textAlign: TextAlign.justify,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
