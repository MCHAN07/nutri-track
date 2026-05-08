import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/food_entry.dart';
import '../models/user_profile.dart';
import '../services/groq_service.dart';

class InputAiScreen extends StatefulWidget {
  final UserProfile profile;
  const InputAiScreen({super.key, required this.profile});

  @override
  State<InputAiScreen> createState() => _InputAiScreenState();
}

class _InputAiScreenState extends State<InputAiScreen> {
  final _controller = TextEditingController();
  final _service = GroqService(apiKey: 'GROQ_API_KEY_DUMMY');

  GroqMealResult? _result;
  bool _loading = false;
  bool _saved = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _analyze() async {
    final text = _controller.text.trim();
    if (text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tulis dulu makanan yang kamu makan.')),
      );
      return;
    }

    setState(() {
      _loading = true;
      _saved = false;
      _result = null;
    });

    try {
      final result = await _service.parseMealText(text, profile: widget.profile);
      final entry = FoodEntry(
        source: EntrySource.ai,
        title: result.title,
        note: result.note,
        totalCalories: result.totalCalories,
        createdAt: DateTime.now(),
        items: result.items,
      );

      await DatabaseHelper.instance.addEntry(entry);

      if (!mounted) return;
      setState(() {
        _result = result;
        _saved = true;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Hasil AI tersimpan ke journal.')),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Gagal memproses input AI.')),
      );
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Input AI'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              'Tulis makanan dengan bahasa bebas. Contoh: "hari ini aku makan nasi 3 entong sama ayam goreng paha".',
              style: TextStyle(color: Colors.white.withOpacity(0.72)),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _controller,
              maxLines: 6,
              textInputAction: TextInputAction.newline,
              decoration: const InputDecoration(
                labelText: 'Input makanan',
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 14),
            SizedBox(
              height: 52,
              child: ElevatedButton.icon(
                onPressed: _loading ? null : _analyze,
                icon: const Icon(Icons.auto_awesome),
                label: Text(_loading ? 'Menganalisis...' : 'Analisis & Simpan'),
              ),
            ),
            const SizedBox(height: 20),
            if (_loading)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: CircularProgressIndicator(),
                ),
              ),
            if (_result != null) ...[
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(_result!.title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 6),
                      Text(
                        _result!.note,
                        style: TextStyle(color: Colors.white.withOpacity(0.7)),
                      ),
                      const Divider(height: 28),
                      ..._result!.items.map(
                        (item) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Row(
                            children: [
                              Expanded(child: Text('${item.name} • ${item.quantity} ${item.unit}')),
                              Text('${item.totalCalories} kkal'),
                            ],
                          ),
                        ),
                      ),
                      const Divider(height: 28),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Total', style: TextStyle(fontWeight: FontWeight.w800)),
                          Text(
                            '${_result!.totalCalories} kkal',
                            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              if (_saved)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(
                    'Entry sudah masuk journal.',
                    style: TextStyle(color: Colors.white.withOpacity(0.72)),
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }
}
