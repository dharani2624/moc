import 'package:material_ui/material_ui.dart';

class ReferenceScreen extends StatelessWidget {
  const ReferenceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reference')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Office contacts, fee schedules, and quick reference guides will appear here.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
