import 'package:flutter/material.dart';

import '../models/laporan.dart';

class LaporanCard extends StatelessWidget {
  const LaporanCard({super.key, required this.laporan});

  final Laporan laporan;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final statusColor = laporan.status == 'Selesai'
        ? colors.tertiary
        : laporan.status == 'Diproses'
        ? colors.primary
        : colors.secondary;
    final tanggal =
        '${laporan.dibuatPada.day.toString().padLeft(2, '0')}/'
        '${laporan.dibuatPada.month.toString().padLeft(2, '0')} '
        '${laporan.dibuatPada.hour.toString().padLeft(2, '0')}:'
        '${laporan.dibuatPada.minute.toString().padLeft(2, '0')}';

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  backgroundColor: colors.primaryContainer,
                  foregroundColor: colors.onPrimaryContainer,
                  child: Icon(_iconForCategory(laporan.kategori)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        laporan.judul,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        laporan.kategori,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    laporan.status,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: statusColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(laporan.deskripsi, style: theme.textTheme.bodyMedium),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.location_on_outlined, size: 17, color: colors.error),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(laporan.lokasi, style: theme.textTheme.bodySmall),
                ),
                Text(tanggal, style: theme.textTheme.labelSmall),
              ],
            ),
          ],
        ),
      ),
    );
  }

  IconData _iconForCategory(String kategori) {
    switch (kategori) {
      case 'Pencurian':
        return Icons.lock_open_outlined;
      case 'Kekerasan':
        return Icons.report_gmailerrorred_outlined;
      default:
        return Icons.shield_outlined;
    }
  }
}
