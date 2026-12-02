import 'package:flutter/material.dart';
import 'package:paisesgui/config/config.dart';
import 'package:paisesgui/data/repositories/paises_repository.dart';
import 'package:paisesgui/domain/entities/pais.dart';
import 'package:paisesgui/ui/screens/infopais_general.dart';
import 'package:paisesgui/ui/screens/infopais_navbar.dart';
import 'package:paisesgui/ui/widgets/my_circular_progress_indicator.dart';

class PaisesScreen extends StatelessWidget {
  final String continente;
  PaisesScreen({required this.continente});

  // Referencia al repositorio, de donde obtendremos la lista de continentes
  final PaisesRepository _repository = PaisesRepository(Config.urlApi);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Países de $continente')),
      body: FutureBuilder<List<Pais>>(
        future: _repository.getPaises(continente),
        builder: (BuildContext context, AsyncSnapshot<List<Pais>> snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const MyCircularProgressIndicator();
          }
          return Center(
            // Proporciona a _creaLlistaPaises la lista de paises de Europa
            child: _creaListaPaises(snapshot.data!),
          );
        },
      ),
    );
  }

  Widget _creaListaPaises(List<Pais> paises) {
    // Recibimos la lista de paises

    // TO-DO
    // Debemos utilizar un ListView.builder para recorrer la lista de países
    // y generar un widget personalizado de tipo PaisCard, con la imagen y el nombre.

    return ListView.builder(
      itemCount: paises.length,
      itemBuilder: (BuildContext context, int index) {
        return PaisCard(
          imagen: paises[index].imagen ?? '',
          nombre: paises[index].nombre,
        );
      },
    );
  }
}

class PaisCard extends StatelessWidget {
  // Este widget recibirá dos argumentos con nombre para construirse:
  // la imagen (imagen) y el nombre del país (nombre)
  const PaisCard({super.key, required this.imagen, required this.nombre});

  final String imagen;
  final String nombre;

  @override
  Widget build(BuildContext context) {
    // TO-DO
    // Devuelve un widget de tipo Card, con el diseño que desees, pero
    // que muestre la imagen  (obtenida de Internet a partir de la url)
    // y el nombre del país.

    return GestureDetector(
      onTap: () {
        Navigator.push<void>(
          context,
          MaterialPageRoute<void>(
            builder: (BuildContext context) =>
                InfoPaisNavBar(nombrePais: nombre),
            // EL PUSH HAY QUE CAMBIARLO A PUSH A NAV BAR (del infopais general y detalle)
          ),
        );
      },
      child: Card(
        // Bordes redondeados de la Card
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15.0),
        ),
        child: Stack(
          children: [
            Image.network(
              imagen,
              height: 200,
              // Para que sea igual de grande que el contenedo
              width: double.infinity,
              // Recorta la imagen para que en todos las Cards Ocupen todo ocupen todo
              fit: BoxFit.cover,
            ),
            Positioned(
              bottom: 40,
              left: 40,
              child: Text(
                nombre,
                style: Theme.of(context).textTheme.displayMedium,
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
