import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SnackbarScreen extends StatelessWidget {
  const SnackbarScreen({super.key});

  static const name = 'snackbar_screen';

  void _showCustomSnackBar(BuildContext context) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: const Text('Hello World'),
          action: SnackBarAction(label: 'Ok', onPressed: () {}),
          duration: const Duration(seconds: 2),
          persist: false,
        ),
      );
  }

  void _openConfirmDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        title: const Text('¿Estás seguro?'),
        content: const Text(
          'Commodo cupidatat irure laborum consequat ea in aute mollit proident officia cillum et officia. Ex elit enim laborum sit sint deserunt pariatur nostrud id est eu culpa quis culpa. Deserunt Lorem esse nisi ut do velit laborum cillum tempor. Dolore ad eu ut mollit do eiusmod. Incididunt consequat sit nulla occaecat proident cillum pariatur.',
        ),
        actions: [
          TextButton(
            onPressed: () => dialogContext.pop(),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => dialogContext.pop(),
            child: const Text('Aceptar'),
          ),
        ],
      ),
    );
  }

  void _openLicensesDialog(BuildContext context) {
    showAboutDialog(
      context: context,
      children: const [
        Text(
          'Exercitation consequat anim commodo incididunt irure. Magna ut eiusmod anim sit enim excepteur dolore nisi nisi occaecat voluptate irure incididunt qui. Id cillum do qui fugiat.',
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Snackbar & Dialogs')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FilledButton.tonal(
              onPressed: () => _openLicensesDialog(context),
              child: const Text('Licencias usadas'),
            ),
            FilledButton.tonal(
              onPressed: () => _openConfirmDialog(context),
              child: const Text('Mostrar Dialog'),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        label: const Text('Mostrar Snackbar'),
        icon: const Icon(Icons.remove_red_eye_outlined),
        onPressed: () => _showCustomSnackBar(context),
      ),
    );
  }
}
