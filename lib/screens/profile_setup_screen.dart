import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/user_profile.dart';
import '../utils/calorie_calculator.dart';
import 'home_screen.dart';

class ProfileSetupScreen extends StatefulWidget {
  final bool onboarding;
  const ProfileSetupScreen({super.key, required this.onboarding});

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  final _heightController = TextEditingController();
  final _weightController = TextEditingController();

  String _gender = 'male';
  String _activityLevel = 'moderate';
  String _goal = 'maintain';
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _nameController.addListener(_handleTextChange);
    _ageController.addListener(_handleTextChange);
    _heightController.addListener(_handleTextChange);
    _weightController.addListener(_handleTextChange);
    _loadExisting();
  }

  void _handleTextChange() {
    if (mounted) setState(() {});
  }

  Future<void> _loadExisting() async {
    final existing = await DatabaseHelper.instance.getProfile();
    if (existing == null || !mounted) return;

    setState(() {
      _nameController.text = existing.name;
      _ageController.text = existing.age.toString();
      _heightController.text = existing.heightCm.toStringAsFixed(0);
      _weightController.text = existing.weightKg.toStringAsFixed(1);
      _gender = existing.gender;
      _activityLevel = existing.activityLevel;
      _goal = existing.goal;
    });
  }

  @override
  void dispose() {
    _nameController.removeListener(_handleTextChange);
    _ageController.removeListener(_handleTextChange);
    _heightController.removeListener(_handleTextChange);
    _weightController.removeListener(_handleTextChange);
    _nameController.dispose();
    _ageController.dispose();
    _heightController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  int _previewTargetCalories() {
    final age = int.tryParse(_ageController.text);
    final height = double.tryParse(_heightController.text);
    final weight = double.tryParse(_weightController.text);

    if (age == null || height == null || weight == null) return 0;

    final profile = UserProfile(
      name: _nameController.text.trim().isEmpty ? 'User' : _nameController.text.trim(),
      age: age,
      heightCm: height,
      weightKg: weight,
      gender: _gender,
      activityLevel: _activityLevel,
      goal: _goal,
      targetCalories: 0,
    );
    return CalorieCalculator.calculateTargetCalories(profile);
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _loading = true);

    try {
      final profile = UserProfile(
        name: _nameController.text.trim(),
        age: int.parse(_ageController.text.trim()),
        heightCm: double.parse(_heightController.text.trim()),
        weightKg: double.parse(_weightController.text.trim()),
        gender: _gender,
        activityLevel: _activityLevel,
        goal: _goal,
        targetCalories: 0,
      );

      final target = CalorieCalculator.calculateTargetCalories(profile);
      final saved = profile.copyWith(targetCalories: target);

      await DatabaseHelper.instance.saveProfile(saved);

      if (!mounted) return;
      if (widget.onboarding) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const HomeScreen()),
        );
      } else {
        Navigator.of(context).pop(true);
      }
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Gagal menyimpan profil. Periksa data yang diisi.')),
      );
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final preview = _previewTargetCalories();

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.onboarding ? 'Lengkapi Profil' : 'Edit Profil'),
        centerTitle: false,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.onboarding
                      ? 'Isi data dasar agar target kalori dihitung akurat.'
                      : 'Perbarui data tubuh bila ada perubahan.',
                  style: TextStyle(color: Colors.white.withOpacity(0.72)),
                ),
                const SizedBox(height: 16),
                _sectionTitle('Identitas'),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(labelText: 'Nama'),
                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Nama wajib diisi' : null,
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: _gender,
                  decoration: const InputDecoration(labelText: 'Jenis kelamin'),
                  items: const [
                    DropdownMenuItem(value: 'male', child: Text('Laki-laki')),
                    DropdownMenuItem(value: 'female', child: Text('Perempuan')),
                  ],
                  onChanged: (v) => setState(() => _gender = v ?? 'male'),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _ageController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: 'Umur'),
                        validator: (v) {
                          final value = int.tryParse(v ?? '');
                          if (value == null) return 'Wajib angka';
                          if (value < 10 || value > 120) return 'Umur tidak valid';
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        controller: _heightController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: 'Tinggi (cm)'),
                        validator: (v) {
                          final value = double.tryParse(v ?? '');
                          if (value == null) return 'Wajib angka';
                          if (value < 100 || value > 230) return 'Tinggi tidak valid';
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _weightController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Berat (kg)'),
                  validator: (v) {
                    final value = double.tryParse(v ?? '');
                    if (value == null) return 'Wajib angka';
                    if (value < 20 || value > 300) return 'Berat tidak valid';
                    return null;
                  },
                ),
                const SizedBox(height: 18),
                _sectionTitle('Aktivitas & Goal'),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  value: _activityLevel,
                  decoration: const InputDecoration(labelText: 'Aktivitas harian'),
                  items: const [
                    DropdownMenuItem(value: 'sedentary', child: Text('Sangat ringan')),
                    DropdownMenuItem(value: 'light', child: Text('Ringan')),
                    DropdownMenuItem(value: 'moderate', child: Text('Sedang')),
                    DropdownMenuItem(value: 'active', child: Text('Aktif')),
                    DropdownMenuItem(value: 'very_active', child: Text('Sangat aktif')),
                  ],
                  onChanged: (v) => setState(() => _activityLevel = v ?? 'moderate'),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: _goal,
                  decoration: const InputDecoration(labelText: 'Tujuan'),
                  items: const [
                    DropdownMenuItem(value: 'lose', child: Text('Turun berat badan')),
                    DropdownMenuItem(value: 'maintain', child: Text('Pertahankan berat')),
                    DropdownMenuItem(value: 'gain', child: Text('Naik berat badan')),
                  ],
                  onChanged: (v) => setState(() => _goal = v ?? 'maintain'),
                ),
                const SizedBox(height: 18),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Container(
                          height: 54,
                          width: 54,
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.primary.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Icon(Icons.auto_graph_rounded),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Target kalori harian',
                                style: TextStyle(color: Colors.white.withOpacity(0.7)),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                preview > 0 ? '$preview kkal' : 'Isi data untuk melihat estimasi',
                                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: ElevatedButton(
                    onPressed: _loading ? null : _save,
                    child: _loading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text(widget.onboarding ? 'Lanjut ke Aplikasi' : 'Simpan Perubahan'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(String text) {
    return Text(
      text,
      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
    );
  }
}
