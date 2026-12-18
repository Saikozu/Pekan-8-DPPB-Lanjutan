import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/laporan_cubit.dart';
import '../models/laporan.dart';
import '../widgets/laporan_card.dart';
import '../widgets/laporan_form_sheet.dart';
import '../widgets/theme_toggle_button.dart';

class LaporanPage extends StatefulWidget {
  const LaporanPage({super.key});

  @override
  State<LaporanPage> createState() => _LaporanPageState();
}

class _LaporanPageState extends State<LaporanPage> {
  static const _filters = [
    'Semua',
    'Pencurian',
    'Kekerasan',
    'Keamanan Lingkungan',
  ];

  String _selectedFilter = 'Semua';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Laporan keamanan'),
        actions: const [ThemeToggleButton()],
      ),
      body: BlocBuilder<LaporanCubit, List<Laporan>>(
        builder: (context, laporan) {
          final visibleReports = _selectedFilter == 'Semua'
              ? laporan
              : laporan
                    .where((item) => item.kategori == _selectedFilter)
                    .toList();

          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            children: [
              Text(
                'Pantau dan sampaikan informasi keamanan di lingkungan Anda.',
                style: theme.textTheme.bodyLarge,
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: () => _showReportForm(context),
                icon: const Icon(Icons.add),
                label: const Text('Buat laporan baru'),
              ),
              const SizedBox(height: 20),
              Text(
                'Kategori laporan',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: _filters.map((filter) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(filter),
                        selected: _selectedFilter == filter,
                        onSelected: (_) {
                          setState(() => _selectedFilter = filter);
                        },
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 16),
              if (visibleReports.isEmpty)
                const _NoFilteredReports()
              else
                ...visibleReports.map(
                  (item) => LaporanCard(key: ValueKey(item.id), laporan: item),
                ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _showReportForm(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => const LaporanFormSheet(),
    );
  }
}

class _NoFilteredReports extends StatelessWidget {
  const _NoFilteredReports();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Icon(
              Icons.search_off_outlined,
              size: 36,
              color: Theme.of(context).colorScheme.secondary,
            ),
            const SizedBox(height: 10),
            const Text('Belum ada laporan pada kategori ini.'),
          ],
        ),
      ),
    );
  }
}
