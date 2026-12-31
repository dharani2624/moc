import 'package:material_ui/material_ui.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Services')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Municipal services and step-by-step procedures will appear here.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
