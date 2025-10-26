import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/tale_provider.dart';

class AddTaleScreen extends StatefulWidget {
  const AddTaleScreen({super.key});

  @override
  State<AddTaleScreen> createState() => _AddTaleScreenState();
}

class _AddTaleScreenState extends State<AddTaleScreen> {
  final _titleCtrl = TextEditingController();
  final _storyCtrl = TextEditingController();
  final _autCtrl = TextEditingController();
  final _mainchCtrl = TextEditingController();
  final _genreCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Fairy Tale')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            children: [
              TextField(
                controller: _titleCtrl,
                decoration: const InputDecoration(labelText: 'Title'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _autCtrl,
                decoration: const InputDecoration(labelText: 'Author'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _genreCtrl,
                decoration: const InputDecoration(labelText: 'Genre'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _mainchCtrl,
                decoration: const InputDecoration(labelText: 'Main Character'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _storyCtrl,
                decoration: const InputDecoration(labelText: 'Story'),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: () {
                  if (_titleCtrl.text.isNotEmpty &&
                      _storyCtrl.text.isNotEmpty &&
                      _autCtrl.text.isNotEmpty &&
                      _mainchCtrl.text.isNotEmpty &&
                      _genreCtrl.text.isNotEmpty) {
                    context.read<TaleProvider>().addTale(
                      _titleCtrl.text,
                      _storyCtrl.text,
                      _autCtrl.text,
                      _mainchCtrl.text,
                      _genreCtrl.text,
                    );
                    Navigator.pop(context);
                  }
                },
                icon: const Icon(Icons.save),
                label: const Text('Save'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
