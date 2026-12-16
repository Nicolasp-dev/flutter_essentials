import 'package:flutter/material.dart';

enum VehicleType {
  car(
    title: 'By Car',
    description:
        'Adipisicing cillum officia fugiat incididunt do esse nisi cupidatat.',
  ),
  plane(
    title: 'By Plane',
    description: 'Commodo officia voluptate veniam officia laborum id pariatur dolore proident eiusmod reprehenderit qui consequat labore.',
  ),
  boat(title: 'By Boat', description: 'Ex laboris minim magna aliqua esse.'),
  submarine(
    title: 'By Submarine',
    description: 'Aute laborum in proident commodo minim voluptate reprehenderit et labore ea et commodo.',
  );

  final String title;
  final String description;

  const VehicleType({required this.title, required this.description});
}

enum Meal {
  breakfast('¿Desayuno?'),
  lunch('¿Almuerzo?'),
  dinner('¿Cena?');

  final String title;

  const Meal(this.title);
}

class UiControlsScreen extends StatelessWidget {
  const UiControlsScreen({super.key});

  static const name = 'ui_control_screen';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('UI Controls')),
      body: const _UiControlsView(),
    );
  }
}

class _UiControlsView extends StatefulWidget {
  const _UiControlsView();

  @override
  State<_UiControlsView> createState() => _UiControlsViewState();
}

class _UiControlsViewState extends State<_UiControlsView> {
  VehicleType _selectedVehicle = VehicleType.car;
  final Set<Meal> _selectedMeals = {};
  bool _isDevMode = true;

  void _toggleMeal(Meal meal, bool? checked) {
    setState(() {
      if (checked == true) {
        _selectedMeals.add(meal);
      } else {
        _selectedMeals.remove(meal);
      }
    });
  }

  void _selectVehicle(VehicleType? vehicle) {
    if (vehicle != null) {
      setState(() => _selectedVehicle = vehicle);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const ClampingScrollPhysics(),
      children: [
        SwitchListTile(
          title: const Text('Developer Mode'),
          subtitle: const Text('Controles adicionales'),
          value: _isDevMode,
          onChanged: (value) => setState(() => _isDevMode = value),
        ),
        ExpansionTile(
          title: const Text('Vehiculo de transporte'),
          subtitle: Text(_selectedVehicle.title),
          children: [
            RadioGroup<VehicleType>(
              groupValue: _selectedVehicle,
              onChanged: _selectVehicle,
              child: Column(
                children: [
                  for (final vehicle in VehicleType.values)
                    RadioListTile(
                      value: vehicle,
                      title: Text(vehicle.title),
                      subtitle: Text(vehicle.description),
                    ),
                ],
              ),
            ),
          ],
        ),
        for (final meal in Meal.values)
          CheckboxListTile(
            title: Text(meal.title),
            value: _selectedMeals.contains(meal),
            onChanged: (checked) => _toggleMeal(meal, checked),
          ),
      ],
    );
  }
}
