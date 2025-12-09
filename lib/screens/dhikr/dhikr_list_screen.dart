import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/dhikr.dart';
import '../../providers/tasbih_provider.dart';

class DhikrListScreen extends StatefulWidget {
  const DhikrListScreen({super.key});

  @override
  State<DhikrListScreen> createState() => _DhikrListScreenState();
}

class _DhikrListScreenState extends State<DhikrListScreen> {
  List<Dhikr> items = [];

  @override
  void initState() {
    super.initState();
    _loadDefaults();
  }

  void _loadDefaults() {
    items = [
      Dhikr(id: 'subhanallah', name: 'SubhanAllah', target: 33),
      Dhikr(id: 'alhamdulillah', name: 'Alhamdulillah', target: 33),
      Dhikr(id: 'allahuakbar', name: 'Allahu Akbar', target: 33),
      Dhikr(id: 'la_ilaha', name: 'La ilaha illallah', target: 33),
      Dhikr(id: 'astaghfirullah', name: 'Astaghfirullah', target: 33),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TasbihProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Dhikr')),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, i) {
          final d = items[i];
          final active = provider.activeDhikr.id == d.id;
          return ListTile(
            title: Text(d.name),
            subtitle: Text('Target: ${d.target}'),
            trailing: active ? const Icon(Icons.check_circle, color: Colors.green) : null,
            onTap: () async {
              await provider.setDhikr(d);
              if (!mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Selected: ${d.name}')));
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          final r = await Navigator.of(context).push(MaterialPageRoute(builder: (_) => const _AddDhikrPage()));
          if (r != null && r is Dhikr) {
            setState(() => items.add(r));
          }
        },
      ),
    );
  }
}

class _AddDhikrPage extends StatefulWidget {
  const _AddDhikrPage({super.key});

  @override
  State<_AddDhikrPage> createState() => _AddDhikrPageState();
}

class _AddDhikrPageState extends State<_AddDhikrPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameC = TextEditingController();
  final _targetC = TextEditingController(text: '33');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Dhikr')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(children: [
            TextFormField(controller: _nameC, decoration: const InputDecoration(labelText: 'Name'), validator: (v) => v == null || v.isEmpty ? 'Required' : null),
            TextFormField(controller: _targetC, decoration: const InputDecoration(labelText: 'Target'), keyboardType: TextInputType.number, validator: (v) => (int.tryParse(v ?? '') ?? 0) <= 0 ? 'Invalid' : null),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: () {
              if (_formKey.currentState!.validate()) {
                final d = Dhikr(id: DateTime.now().millisecondsSinceEpoch.toString(), name: _nameC.text.trim(), target: int.parse(_targetC.text.trim()), isCustom: true);
                Navigator.of(context).pop(d);
              }
            }, child: const Text('Save'))
          ]),
        ),
      ),
    );
  }
}
