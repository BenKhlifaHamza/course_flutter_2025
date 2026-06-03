import 'package:flutter/material.dart';

class DropDownListWidget2 extends StatelessWidget {
  const DropDownListWidget2({super.key});

  static const List<String> cities = [
    'Tunis',
    'Ariana',
    'Ben Arous',
    'Manouba',
    'Nabeul',
    'Zaghouan',
    'Bizerte',
    'Beja',
    'Jendouba',
    'Kef',
    'Siliana',
    'Sousse',
    'Monastir',
    'Mahdia',
    'Sfax',
    'Kairouan',
    'Kasserine',
    'Sidi Bouzid',
    'Gabes',
    'Medenine',
    'Tataouine',
    'Gafsa',
    'Tozeur',
    'Kebili',
  ];

  @override
  Widget build(BuildContext context) {
    return
    Center(
      child: DropdownMenu<String>(
        width: 300,
        menuHeight: 300,
        label: const Text('City'),
        helperText: 'Choose Your City !',
        leadingIcon: const Icon(Icons.location_city),
        dropdownMenuEntries: List.generate(
          cities.length,
          (index) => DropdownMenuEntry<String>(
            value: cities[index],
            label: cities[index],
          ),
        ),
        onSelected: (value) {
          debugPrint('Ville sélectionnée : $value');
        },
      ),
    );
  }
}
