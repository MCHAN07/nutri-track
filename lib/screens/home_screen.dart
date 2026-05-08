import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../database/database_helper.dart';
import '../models/food_entry.dart';
import '../models/user_profile.dart';
import '../utils/calorie_calculator.dart';
import '../widgets/calorie_ring.dart';
import 'input_ai_screen.dart';
import 'input_manual_screen.dart';
import 'journal_screen.dart';
import 'profile_setup_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  UserProfile? _profile;
  List<FoodEntry> _todayEntries = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final profile = await DatabaseHelper.instance.getProfile();
    final entries = await DatabaseHelper.instance.getEntriesForDate(DateTime.now());

    if (!mounted) return;
    setState(() {
      _profile = profile;
      _todayEntries = entries;
      _loading = false;
    });
  }

  int get _consumed => _todayEntries.fold<int>(0, (sum, item) => sum + item.totalCalories);
  int get _target => _profile?.targetCalories ?? 0;
  int get _remaining => (_target - _consumed).clamp(0, 999999).toInt();

  Future<void> _openManual() async {
    if (_profile == null) return;
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => InputManualScreen(profile: _profile!)),
    );
    if (result == true) await _load();
  }

  Future<void> _openAi() async {
    if (_profile == null) return;
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => InputAiScreen(profile: _profile!)),
    );
    if (result == true) await _load();
    await _load();
  }

  Future<void> _openJournal() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const JournalScreen()),
    );
    await _load();
  }

  Future<void> _editProfile() async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => const ProfileSetupScreen(onboarding: false)),
    );
    if (result == true) {
      await _load();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final profile = _profile;
    if (profile == null) {
      return const Scaffold(
        body: Center(child: Text('Profil belum tersedia.')),
      );
    }

    final now = DateFormat('EEEE, dd MMMM yyyy', 'id_ID').format(DateTime.now());

    return Scaffold(
      appBar: AppBar(
        title: Text('Halo, ${profile.name}'),
        actions: [
          IconButton(
            onPressed: _editProfile,
            icon: const Icon(Icons.person_outline),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _load,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(now, style: TextStyle(color: Colors.white.withOpacity(0.68))),
            const SizedBox(height: 14),
            CalorieRing(
              consumed: _consumed,
              target: _target,
              label: 'Calories Intake Remaining',
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _statCard(
                    title: 'Target',
                    value: CalorieCalculator.formatCalories(_target),
                    icon: Icons.flag_outlined,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _statCard(
                    title: 'Food eaten',
                    value: CalorieCalculator.formatCalories(_consumed),
                    icon: Icons.restaurant_outlined,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _statCard(
              title: 'Remaining',
              value: CalorieCalculator.formatCalories(_remaining),
              icon: Icons.bolt_outlined,
            ),
            const SizedBox(height: 16),
            _quickActions(),
            const SizedBox(height: 18),
            Text(
              'Today journal',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 10),
            if (_todayEntries.isEmpty)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    'Belum ada input hari ini.',
                    style: TextStyle(color: Colors.white.withOpacity(0.7)),
                  ),
                ),
              )
            else
              ..._todayEntries.map(
                (entry) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Card(
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      title: Text(entry.title, style: const TextStyle(fontWeight: FontWeight.w700)),
                      subtitle: Text(
                        '${entry.sourceLabel} • ${DateFormat('HH:mm').format(entry.createdAt)} • ${entry.shortItemsText}',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      trailing: Text(
                        '${entry.totalCalories} kkal',
                        style: const TextStyle(fontWeight: FontWeight.w800),
                      ),
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _statCard({
    required String title,
    required String value,
    required IconData icon,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              height: 46,
              width: 46,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary.withOpacity(0.14),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(color: Colors.white.withOpacity(0.68))),
                  const SizedBox(height: 4),
                  Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _quickActions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Tambah makanan',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 56,
                child: ElevatedButton.icon(
                  onPressed: _openManual,
                  icon: const Icon(Icons.playlist_add),
                  label: const Text('Manual'),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: SizedBox(
                height: 56,
                child: ElevatedButton.icon(
                  onPressed: _openAi,
                  icon: const Icon(Icons.auto_awesome),
                  label: const Text('AI'),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          height: 52,
          child: OutlinedButton.icon(
            onPressed: _openJournal,
            icon: const Icon(Icons.history),
            label: const Text('Buka Journal'),
          ),
        ),
      ],
    );
  }
}
