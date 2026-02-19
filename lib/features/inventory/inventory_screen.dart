import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_theme.dart';
import '../../core/database/app_database.dart';
import 'providers/inventory_provider.dart';
import 'add_edit_screen.dart';

class InventoryScreen extends ConsumerWidget {
  const InventoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final laptopsAsync = ref.watch(filteredLaptopProvider);
    final searchController = TextEditingController(
      text: ref.watch(searchQueryProvider),
    );

    return Scaffold(
      backgroundColor: AppTheme.bgPrimary,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Inventaris Laptop',
                      style: TextStyle(
                        color: AppTheme.textPrimary,
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Manajemen data perangkat laptop',
                      style: TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                FilledButton.icon(
                  onPressed: () => _openAddEdit(context, ref, null),
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('Tambah Laptop'),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppTheme.accent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Search bar
            Container(
              decoration: BoxDecoration(
                color: AppTheme.bgSurface,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppTheme.borderColor),
              ),
              child: TextField(
                controller: searchController,
                style: const TextStyle(
                  color: AppTheme.textPrimary,
                  fontSize: 14,
                ),
                decoration: const InputDecoration(
                  hintText: 'Cari nama, merk, atau lokasi...',
                  hintStyle: TextStyle(color: AppTheme.textMuted, fontSize: 14),
                  prefixIcon: Icon(
                    Icons.search,
                    color: AppTheme.textMuted,
                    size: 20,
                  ),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 14,
                    horizontal: 16,
                  ),
                ),
                onChanged:
                    (v) => ref.read(searchQueryProvider.notifier).state = v,
              ),
            ),
            const SizedBox(height: 16),

            // List
            Expanded(
              child: laptopsAsync.when(
                loading:
                    () => const Center(
                      child: CircularProgressIndicator(color: AppTheme.accent),
                    ),
                error:
                    (e, _) => Center(
                      child: Text(
                        'Error: $e',
                        style: const TextStyle(color: AppTheme.accentRed),
                      ),
                    ),
                data: (laptops) {
                  if (laptops.isEmpty) {
                    return const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.devices_outlined,
                            size: 64,
                            color: AppTheme.textMuted,
                          ),
                          SizedBox(height: 12),
                          Text(
                            'Belum ada data laptop',
                            style: TextStyle(
                              color: AppTheme.textMuted,
                              fontSize: 16,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            'Tekan "Tambah Laptop" untuk mulai',
                            style: TextStyle(
                              color: AppTheme.textMuted,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    );
                  }
                  return ListView.separated(
                    itemCount: laptops.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder:
                        (_, i) => _LaptopCard(
                          laptop: laptops[i],
                          onEdit: () => _openAddEdit(context, ref, laptops[i]),
                          onDelete:
                              () => _confirmDelete(context, ref, laptops[i]),
                        ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openAddEdit(BuildContext ctx, WidgetRef ref, Laptop? laptop) {
    showDialog(context: ctx, builder: (_) => AddEditScreen(laptop: laptop));
  }

  void _confirmDelete(BuildContext ctx, WidgetRef ref, Laptop laptop) {
    showDialog(
      context: ctx,
      builder:
          (_) => AlertDialog(
            backgroundColor: AppTheme.bgSurface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: const BorderSide(color: AppTheme.borderColor),
            ),
            title: const Text(
              'Hapus Laptop?',
              style: TextStyle(color: AppTheme.textPrimary),
            ),
            content: Text(
              'Data "${laptop.nama}" akan dihapus permanen.',
              style: const TextStyle(color: AppTheme.textSecondary),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text(
                  'Batal',
                  style: TextStyle(color: AppTheme.textSecondary),
                ),
              ),
              FilledButton(
                onPressed: () {
                  ref
                      .read(inventoryNotifierProvider.notifier)
                      .deleteLaptop(laptop.id);
                  Navigator.pop(ctx);
                },
                style: FilledButton.styleFrom(
                  backgroundColor: AppTheme.accentRed,
                ),
                child: const Text('Hapus'),
              ),
            ],
          ),
    );
  }
}

class _LaptopCard extends StatelessWidget {
  const _LaptopCard({
    required this.laptop,
    required this.onEdit,
    required this.onDelete,
  });

  final Laptop laptop;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  Color _kondisiColor(String k) {
    switch (k.toLowerCase()) {
      case 'baik':
        return AppTheme.accentGreen;
      case 'rusak':
        return AppTheme.accentRed;
      case 'servis':
        return AppTheme.accentOrange;
      default:
        return AppTheme.textMuted;
    }
  }

  @override
  Widget build(BuildContext context) {
    final kondisiColor = _kondisiColor(laptop.kondisi);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.bgCard,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Row(
        children: [
          // Icon
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppTheme.accent.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.laptop_outlined,
              color: AppTheme.accent,
              size: 22,
            ),
          ),
          const SizedBox(width: 14),

          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      laptop.nama,
                      style: const TextStyle(
                        color: AppTheme.textPrimary,
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: kondisiColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: kondisiColor.withOpacity(0.4),
                        ),
                      ),
                      child: Text(
                        laptop.kondisi,
                        style: TextStyle(
                          color: kondisiColor,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  '${laptop.merk} • ${laptop.lokasi}',
                  style: const TextStyle(
                    color: AppTheme.textSecondary,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  laptop.spesifikasi,
                  style: const TextStyle(
                    color: AppTheme.textMuted,
                    fontSize: 12,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),

          // Actions
          Row(
            children: [
              IconButton(
                onPressed: onEdit,
                icon: const Icon(
                  Icons.edit_outlined,
                  size: 18,
                  color: AppTheme.textSecondary,
                ),
                tooltip: 'Edit',
              ),
              IconButton(
                onPressed: onDelete,
                icon: const Icon(
                  Icons.delete_outlined,
                  size: 18,
                  color: AppTheme.accentRed,
                ),
                tooltip: 'Hapus',
              ),
            ],
          ),
        ],
      ),
    );
  }
}
