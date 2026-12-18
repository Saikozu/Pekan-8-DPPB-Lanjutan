import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/laporan_cubit.dart';
import '../models/laporan.dart';
import '../widgets/laporan_card.dart';
import '../widgets/theme_toggle_button.dart';

class RiwayatPage extends StatelessWidget {
  const RiwayatPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Riwayat laporan'),
        actions: const [ThemeToggleButton()],
      ),
      body: BlocBuilder<LaporanCubit, List<Laporan>>(
        builder: (context, laporan) {
          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            children: [
              Text(
                'Semua laporan keamanan yang tercatat di SahabatWarga.',
                style: theme.textTheme.bodyLarge,
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Icon(
                        Icons.fact_check_outlined,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          '${laporan.length} laporan tercatat',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              if (laporan.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Text('Riwayat laporan masih kosong.'),
                  ),
                )
              else
                ...laporan.map(
                  (item) => LaporanCard(key: ValueKey(item.id), laporan: item),
                ),
            ],
          );
        },
      ),
    );
  }
}
