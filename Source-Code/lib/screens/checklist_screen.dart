import 'package:material_ui/material_ui.dart';

class ChecklistScreen extends StatelessWidget {
  const ChecklistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Checklist')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Your saved document checklists and progress will appear here.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
