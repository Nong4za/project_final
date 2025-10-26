import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/tale.dart';
import '../providers/tale_provider.dart';

class EditTaleScreen extends StatefulWidget {
  final Tale tale;
  const EditTaleScreen({super.key, required this.tale});

  @override
  State<EditTaleScreen> createState() => _EditTaleScreenState();
}

class _EditTaleScreenState extends State<EditTaleScreen> {
  late TextEditingController _titleCtrl;
  late TextEditingController _storyCtrl;
  late TextEditingController _autCtrl;
  late TextEditingController _mainchCtrl;
  late TextEditingController _genreCtrl;

  @override
  void initState() {
    super.initState();
    _titleCtrl = TextEditingController(text: widget.tale.title);
    _storyCtrl = TextEditingController(text: widget.tale.story);
    _autCtrl = TextEditingController(text: widget.tale.aut);
    _mainchCtrl = TextEditingController(text: widget.tale.mainch);
    _genreCtrl = TextEditingController(text: widget.tale.genre);
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _storyCtrl.dispose();
    _autCtrl.dispose();
    _mainchCtrl.dispose();
    _genreCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Fairy Tale'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          children: [
            TextField(
              controller: _titleCtrl,
              decoration: const InputDecoration(
                labelText: 'Title',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _autCtrl,
              decoration: const InputDecoration(
                labelText: 'Author',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _genreCtrl,
              decoration: const InputDecoration(
                labelText: 'Genre',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _mainchCtrl,
              decoration: const InputDecoration(
                labelText: 'Main Character',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _storyCtrl,
              decoration: const InputDecoration(
                labelText: 'Story',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              icon: const Icon(Icons.save),
              label: const Text('Save Changes'),
              onPressed: () async {
                if (_titleCtrl.text.isEmpty || _storyCtrl.text.isEmpty || _autCtrl.text.isEmpty || _mainchCtrl.text.isEmpty || _genreCtrl.text.isEmpty) return;

                final updated = widget.tale.copyWith(
                  title: _titleCtrl.text,
                  aut: _autCtrl.text,
                  genre: _genreCtrl.text,
                  mainch: _mainchCtrl.text,
                  story: _storyCtrl.text,
                );

                await context.read<TaleProvider>().updateTale(updated);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
