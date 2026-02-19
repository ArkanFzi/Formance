import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' as drift;
import '../../core/theme/app_theme.dart';
import '../../core/database/app_database.dart';
import 'providers/inventory_provider.dart';

class AddEditScreen extends ConsumerStatefulWidget {
  const AddEditScreen({super.key, this.laptop});
  final Laptop? laptop;

  @override
  ConsumerState<AddEditScreen> createState() => _AddEditScreenState();
}

class _AddEditScreenState extends ConsumerState<AddEditScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _namaCtrl;
  late final TextEditingController _merkCtrl;
  late final TextEditingController _spekCtrl;
  late final TextEditingController _lokasiCtrl;
  late final TextEditingController _catatanCtrl;
  late String _kondisi;
  late DateTime _tanggalBeli;

  final List<String> _kondisiOptions = ['Baik', 'Rusak', 'Servis'];

  @override
  void initState() {
    super.initState();
    final l = widget.laptop;
    _namaCtrl = TextEditingController(text: l?.nama ?? '');
    _merkCtrl = TextEditingController(text: l?.merk ?? '');
    _spekCtrl = TextEditingController(text: l?.spesifikasi ?? '');
    _lokasiCtrl = TextEditingController(text: l?.lokasi ?? '');
    _catatanCtrl = TextEditingController(text: l?.catatan ?? '');
    _kondisi = l?.kondisi ?? 'Baik';
    _tanggalBeli = l?.tanggalBeli ?? DateTime.now();
  }

  @override
  void dispose() {
    _namaCtrl.dispose();
    _merkCtrl.dispose();
    _spekCtrl.dispose();
    _lokasiCtrl.dispose();
    _catatanCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final notifier = ref.read(inventoryNotifierProvider.notifier);

    if (widget.laptop == null) {
      await notifier.addLaptop(
        nama: _namaCtrl.text.trim(),
        merk: _merkCtrl.text.trim(),
        spesifikasi: _spekCtrl.text.trim(),
        kondisi: _kondisi,
        lokasi: _lokasiCtrl.text.trim(),
        tanggalBeli: _tanggalBeli,
        catatan:
            _catatanCtrl.text.trim().isEmpty ? null : _catatanCtrl.text.trim(),
      );
    } else {
      await notifier.updateLaptop(
        widget.laptop!.copyWith(
          nama: _namaCtrl.text.trim(),
          merk: _merkCtrl.text.trim(),
          spesifikasi: _spekCtrl.text.trim(),
          kondisi: _kondisi,
          lokasi: _lokasiCtrl.text.trim(),
          tanggalBeli: _tanggalBeli,
          catatan: drift.Value(
            _catatanCtrl.text.trim().isEmpty ? null : _catatanCtrl.text.trim(),
          ),
        ),
      );
    }

    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.laptop != null;

    return Dialog(
      backgroundColor: AppTheme.bgSurface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: AppTheme.borderColor),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isEdit ? 'Edit Laptop' : 'Tambah Laptop Baru',
                    style: const TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 24),

                  Row(
                    children: [
                      Expanded(
                        child: _buildField(
                          controller: _namaCtrl,
                          label: 'Nama / Label',
                          hint: 'cth: Dell-Lab-01',
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildField(
                          controller: _merkCtrl,
                          label: 'Merk',
                          hint: 'cth: Dell, Lenovo',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  _buildField(
                    controller: _spekCtrl,
                    label: 'Spesifikasi',
                    hint: 'cth: Intel i5, 8GB RAM, 256GB SSD',
                    maxLines: 2,
                  ),
                  const SizedBox(height: 14),

                  Row(
                    children: [
                      Expanded(
                        child: _buildField(
                          controller: _lokasiCtrl,
                          label: 'Lokasi / Ruangan',
                          hint: 'cth: Lab A, Ruang Kerja',
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Kondisi',
                              style: TextStyle(
                                color: AppTheme.textSecondary,
                                fontSize: 13,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                              ),
                              decoration: BoxDecoration(
                                color: AppTheme.bgCard,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: AppTheme.borderColor),
                              ),
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  value: _kondisi,
                                  isExpanded: true,
                                  dropdownColor: AppTheme.bgCard,
                                  style: const TextStyle(
                                    color: AppTheme.textPrimary,
                                    fontSize: 14,
                                  ),
                                  items:
                                      _kondisiOptions
                                          .map(
                                            (k) => DropdownMenuItem(
                                              value: k,
                                              child: Text(k),
                                            ),
                                          )
                                          .toList(),
                                  onChanged:
                                      (v) => setState(() => _kondisi = v!),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // Tanggal Beli
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Tanggal Beli',
                        style: TextStyle(
                          color: AppTheme.textSecondary,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 6),
                      InkWell(
                        onTap: () async {
                          final picked = await showDatePicker(
                            context: context,
                            initialDate: _tanggalBeli,
                            firstDate: DateTime(2000),
                            lastDate: DateTime.now(),
                            builder:
                                (ctx, child) => Theme(
                                  data: ThemeData.dark().copyWith(
                                    colorScheme: const ColorScheme.dark(
                                      primary: AppTheme.accent,
                                      surface: AppTheme.bgSurface,
                                    ),
                                  ),
                                  child: child!,
                                ),
                          );
                          if (picked != null) {
                            setState(() => _tanggalBeli = picked);
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 14,
                          ),
                          decoration: BoxDecoration(
                            color: AppTheme.bgCard,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: AppTheme.borderColor),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.calendar_today_outlined,
                                size: 16,
                                color: AppTheme.textMuted,
                              ),
                              const SizedBox(width: 10),
                              Text(
                                '${_tanggalBeli.day}/${_tanggalBeli.month}/${_tanggalBeli.year}',
                                style: const TextStyle(
                                  color: AppTheme.textPrimary,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  _buildField(
                    controller: _catatanCtrl,
                    label: 'Catatan (opsional)',
                    hint: 'Info tambahan...',
                    maxLines: 2,
                    required: false,
                  ),
                  const SizedBox(height: 24),

                  // Buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text(
                          'Batal',
                          style: TextStyle(color: AppTheme.textSecondary),
                        ),
                      ),
                      const SizedBox(width: 12),
                      FilledButton(
                        onPressed: _save,
                        style: FilledButton.styleFrom(
                          backgroundColor: AppTheme.accent,
                        ),
                        child: Text(isEdit ? 'Simpan Perubahan' : 'Tambahkan'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required String hint,
    int maxLines = 1,
    bool required = true,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          style: const TextStyle(color: AppTheme.textPrimary, fontSize: 14),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: AppTheme.textMuted, fontSize: 14),
            filled: true,
            fillColor: AppTheme.bgCard,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: AppTheme.borderColor),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: AppTheme.borderColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: AppTheme.accent),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 12,
            ),
          ),
          validator:
              required
                  ? (v) =>
                      (v == null || v.trim().isEmpty) ? 'Wajib diisi' : null
                  : null,
        ),
      ],
    );
  }
}
