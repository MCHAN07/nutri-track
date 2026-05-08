import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/food_entry.dart';
import '../models/food_item.dart';
import '../models/user_profile.dart';
import '../utils/indonesian_foods.dart';
import '../widgets/food_card.dart';

class InputManualScreen extends StatefulWidget {
  final UserProfile profile;
  const InputManualScreen({super.key, required this.profile});

  @override
  State<InputManualScreen> createState() => _InputManualScreenState();
}

class _InputManualScreenState extends State<InputManualScreen> {
  final _mealController = TextEditingController(text: 'Makan Hari Ini');
  final _searchController = TextEditingController();
  final _customNameController = TextEditingController();
  final _customCaloriesController = TextEditingController();
  final _customUnitController = TextEditingController(text: 'porsi');
  final _customQtyController = TextEditingController(text: '1');

  final List<FoodItem> _selected = [];

  String _searchQuery = '';
  FoodCategory _selectedCategory = FoodCategory.all;
  bool _saving = false;

  int get _totalCalories =>
      _selected.fold<int>(0, (sum, item) => sum + item.totalCalories);

  List<FoodItem> get _filteredCatalog => IndonesianFoods.search(
        query: _searchQuery,
        category: _selectedCategory,
      );

  @override
  void dispose() {
    _mealController.dispose();
    _searchController.dispose();
    _customNameController.dispose();
    _customCaloriesController.dispose();
    _customUnitController.dispose();
    _customQtyController.dispose();
    super.dispose();
  }

  void _addCatalogItem(FoodItem item) {
    final index = _selected.indexWhere(
      (e) =>
          e.name == item.name &&
          e.unit == item.unit &&
          e.caloriesPerUnit == item.caloriesPerUnit,
    );

    setState(() {
      if (index >= 0) {
        final current = _selected[index];
        _selected[index] = current.copyWith(quantity: current.quantity + 1);
      } else {
        _selected.add(item.copyWith(quantity: 1));
      }
    });
  }

  void _removeCatalogItem(FoodItem item) {
    final index = _selected.indexWhere(
      (e) =>
          e.name == item.name &&
          e.unit == item.unit &&
          e.caloriesPerUnit == item.caloriesPerUnit,
    );
    if (index < 0) return;

    setState(() {
      final current = _selected[index];
      if (current.quantity > 1) {
        _selected[index] = current.copyWith(quantity: current.quantity - 1);
      } else {
        _selected.removeAt(index);
      }
    });
  }

  void _addCustomItem() {
    final name = _customNameController.text.trim();
    final calories = int.tryParse(_customCaloriesController.text.trim());
    final unit = _customUnitController.text.trim().isEmpty
        ? 'porsi'
        : _customUnitController.text.trim();
    final qty = int.tryParse(_customQtyController.text.trim()) ?? 1;

    if (name.isEmpty || calories == null || calories < 0 || qty < 1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Lengkapi item custom terlebih dahulu.')),
      );
      return;
    }

    setState(() {
      _selected.add(
        FoodItem(
          name: name,
          unit: unit,
          caloriesPerUnit: calories,
          quantity: qty,
          isCustom: true,
        ),
      );
      _customNameController.clear();
      _customCaloriesController.clear();
      _customUnitController.text = 'porsi';
      _customQtyController.text = '1';
    });
  }

  Future<void> _saveEntry() async {
    if (_selected.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pilih minimal satu makanan.')),
      );
      return;
    }

    setState(() => _saving = true);

    try {
      final entry = FoodEntry(
        source: EntrySource.manual,
        title: _mealController.text.trim().isEmpty
            ? 'Manual Intake'
            : _mealController.text.trim(),
        note: 'Input manual oleh user',
        totalCalories: _totalCalories,
        createdAt: DateTime.now(),
        items: List<FoodItem>.from(_selected),
      );

      await DatabaseHelper.instance.addEntry(entry);

      if (!mounted) return;
      Navigator.of(context).pop(true);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Gagal menyimpan entry manual.')),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _openFilterSheet() async {
    final chosen = await showModalBottomSheet<FoodCategory>(
      context: context,
      showDragHandle: true,
      backgroundColor: const Color(0xFF101720),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 6, 16, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Filter kategori',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(context, FoodCategory.all),
                      child: const Text('Reset'),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: FoodCategory.values.map((cat) {
                    final selected = _selectedCategory == cat;
                    return ChoiceChip(
                      selected: selected,
                      label: Text(cat.label),
                      avatar: Icon(
                        cat.icon,
                        size: 18,
                        color: selected ? Colors.black : Colors.white70,
                      ),
                      onSelected: (_) => Navigator.pop(context, cat),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        );
      },
    );

    if (chosen != null) {
      setState(() => _selectedCategory = chosen);
    }
  }

  void _clearSearch() {
    setState(() {
      _searchController.clear();
      _searchQuery = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    final catalog = _filteredCatalog;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Input Manual'),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  TextField(
                    controller: _mealController,
                    decoration: const InputDecoration(
                      labelText: 'Judul meal',
                    ),
                  ),
                  const SizedBox(height: 16),
                  _sectionCard(
                    title: 'Custom food',
                    child: Column(
                      children: [
                        TextField(
                          controller: _customNameController,
                          decoration: const InputDecoration(
                            labelText: 'Nama makanan',
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              flex: 2,
                              child: TextField(
                                controller: _customCaloriesController,
                                keyboardType: TextInputType.number,
                                decoration: const InputDecoration(
                                  labelText: 'Kalori / unit',
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: TextField(
                                controller: _customQtyController,
                                keyboardType: TextInputType.number,
                                decoration: const InputDecoration(labelText: 'Qty'),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          controller: _customUnitController,
                          decoration: const InputDecoration(labelText: 'Unit'),
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: ElevatedButton.icon(
                            onPressed: _addCustomItem,
                            icon: const Icon(Icons.add),
                            label: const Text('Tambah custom'),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  _sectionTitle('Cari makanan / minuman'),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _searchController,
                          onChanged: (value) {
                            setState(() => _searchQuery = value);
                          },
                          decoration: InputDecoration(
                            hintText: 'Contoh: nasi, teh, ayam, kopi...',
                            prefixIcon: const Icon(Icons.search),
                            suffixIcon: _searchQuery.isEmpty
                                ? null
                                : IconButton(
                                    onPressed: _clearSearch,
                                    icon: const Icon(Icons.close),
                                  ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      SizedBox(
                        height: 56,
                        child: ElevatedButton.icon(
                          onPressed: _openFilterSheet,
                          icon: const Icon(Icons.tune_rounded),
                          label: Text(_selectedCategory.label),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      ActionChip(
                        avatar: const Icon(Icons.close, size: 18),
                        label: const Text('Reset filter'),
                        onPressed: () {
                          setState(() {
                            _selectedCategory = FoodCategory.all;
                            _searchQuery = '';
                            _searchController.clear();
                          });
                        },
                      ),
                      Chip(
                        label: Text('Hasil: ${catalog.length} item'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _sectionTitle('Daftar item'),
                  const SizedBox(height: 8),
                  if (catalog.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 24),
                      child: Center(
                        child: Text(
                          'Tidak ada hasil yang cocok.',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.65),
                          ),
                        ),
                      ),
                    )
                  else
                    ...catalog.map(
                      (item) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: FoodCard(
                          item: item,
                          showRemove: false,
                          onAdd: () => _addCatalogItem(item),
                          onRemove: () {},
                        ),
                      ),
                    ),
                  const SizedBox(height: 16),
                  _sectionTitle('Pilihan kamu'),
                  const SizedBox(height: 8),
                  if (_selected.isEmpty)
                    Text(
                      'Belum ada item dipilih.',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.65),
                      ),
                    )
                  else
                    ..._selected.map(
                      (item) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: FoodCard(
                          item: item,
                          onAdd: () => _addCatalogItem(item),
                          onRemove: () => _removeCatalogItem(item),
                        ),
                      ),
                    ),
                  const SizedBox(height: 80),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF101720),
                border: Border(
                  top: BorderSide(color: Colors.white.withValues(alpha: 0.06)),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Total',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.7),
                          ),
                        ),
                        Text(
                          '$_totalCalories kkal',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 52,
                    child: ElevatedButton(
                      onPressed: _saving ? null : _saveEntry,
                      child: _saving
                          ? const SizedBox(
                              height: 18,
                              width: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Text('Simpan'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionCard({required String title, required Widget child}) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String text) => Text(
        text,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
      );
}