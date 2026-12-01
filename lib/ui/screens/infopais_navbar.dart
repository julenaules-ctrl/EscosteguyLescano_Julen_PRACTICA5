import 'package:flutter/material.dart';
import 'package:paisesgui/ui/screens/infopais_general.dart';
import 'package:paisesgui/ui/screens/infopais_detalle.dart';

class InfoPaisNavBar extends StatefulWidget {
  final String nombrePais;
  const InfoPaisNavBar({super.key, required this.nombrePais});

  @override
  State<InfoPaisNavBar> createState() => _InfoPaisNavBarState();
}

class _InfoPaisNavBarState extends State<InfoPaisNavBar> {
  int indexActual = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: NavigationBar(
        onDestinationSelected: (int index) {
          setState(() {
            indexActual = index;
          });
        },
        selectedIndex: indexActual,
        destinations: const <Widget>[
          NavigationDestination(
            icon: Icon(Icons.info_outline),
            selectedIcon: Icon(Icons.info),
            label: 'Información general',
          ),
          NavigationDestination(
            icon: Icon(Icons.wb_sunny_outlined),
            selectedIcon: Icon(Icons.wb_sunny),
            label: 'Información detallada',
          ),
        ],
      ),

      body: <Widget>[
        InfoPaisGeneral(nombrePais: widget.nombrePais),
        InfoPaisDetalle(nombrePais: widget.nombrePais),
      ][indexActual],
    );
  }
}
