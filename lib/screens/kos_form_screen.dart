import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/kos.dart';
import '../providers/auth_provider.dart';
import '../providers/kos_provider.dart';

class KosFormScreen extends StatefulWidget {
  final Kos? kos;

  const KosFormScreen({super.key, this.kos});

  @override
  State<KosFormScreen> createState() => _KosFormScreenState();
}

class _KosFormScreenState extends State<KosFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _areaController;
  late final TextEditingController _addressController;
  late final TextEditingController _priceController;
  late final TextEditingController _facilitiesController;
  late final TextEditingController _roomsController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _phoneController;

  @override
  void initState() {
    super.initState();
    final k = widget.kos;
    _nameController = TextEditingController(text: k?.name ?? '');
    _areaController = TextEditingController(text: k?.area ?? '');
    _addressController = TextEditingController(text: k?.address ?? '');
    _priceController =
        TextEditingController(text: k != null ? k.price.toString() : '');
    _facilitiesController =
        TextEditingController(text: k != null ? k.facilities.join(', ') : '');
    _roomsController = TextEditingController(
      text: k != null ? k.availableRooms.toString() : '1',
    );
    _descriptionController =
        TextEditingController(text: k?.description ?? '');
    _phoneController = TextEditingController(text: k?.contactPhone ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _areaController.dispose();
    _addressController.dispose();
    _priceController.dispose();
    _facilitiesController.dispose();
    _roomsController.dispose();
    _descriptionController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final ownerId = context.read<AuthProvider>().currentUser?.id;
    if (ownerId == null) return;

    final facilities = _facilitiesController.text
        .split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();

    final data = <String, dynamic>{
      'name': _nameController.text.trim(),
      'area': _areaController.text.trim(),
      'address': _addressController.text.trim(),
      'price': int.parse(_priceController.text.trim()),
      'facilities': facilities,
      'available_rooms': int.parse(_roomsController.text.trim()),
      'description': _descriptionController.text.trim().isEmpty
          ? null
          : _descriptionController.text.trim(),
      'contact_phone': _phoneController.text.trim().isEmpty
          ? null
          : _phoneController.text.trim(),
    };

    final provider = context.read<KosProvider>();
    final ok = widget.kos == null
        ? await provider.createKos(data, ownerId)
        : await provider.updateKos(widget.kos!.id, data, ownerId);

    if (!mounted) return;
    if (ok) {
      Navigator.pop(context);
    } else if (provider.errorMessage != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(provider.errorMessage!)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.kos != null;
    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? 'Edit Kos' : 'Tambah Kos')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextFormField(
                    controller: _nameController,
                    decoration: const InputDecoration(labelText: 'Nama Kos'),
                    validator: (v) =>
                        v == null || v.trim().isEmpty ? 'Wajib diisi' : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _areaController,
                    decoration: const InputDecoration(labelText: 'Area'),
                    validator: (v) =>
                        v == null || v.trim().isEmpty ? 'Wajib diisi' : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _addressController,
                    decoration: const InputDecoration(labelText: 'Alamat'),
                    validator: (v) =>
                        v == null || v.trim().isEmpty ? 'Wajib diisi' : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _priceController,
                    keyboardType: TextInputType.number,
                    decoration:
                        const InputDecoration(labelText: 'Harga per Bulan'),
                    validator: (v) {
                      final parsed = int.tryParse(v?.trim() ?? '');
                      if (parsed == null || parsed < 0) {
                        return 'Masukkan angka >= 0';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _roomsController,
                    keyboardType: TextInputType.number,
                    decoration:
                        const InputDecoration(labelText: 'Kamar Tersedia'),
                    validator: (v) {
                      final parsed = int.tryParse(v?.trim() ?? '');
                      if (parsed == null || parsed < 0) {
                        return 'Masukkan angka >= 0';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _facilitiesController,
                    decoration: const InputDecoration(
                      labelText: 'Fasilitas (pisahkan dengan koma)',
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _phoneController,
                    decoration:
                        const InputDecoration(labelText: 'No. Kontak (Opsional)'),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _descriptionController,
                    maxLines: 3,
                    decoration:
                        const InputDecoration(labelText: 'Deskripsi (Opsional)'),
                  ),
                  const SizedBox(height: 20),
                  Consumer<KosProvider>(
                    builder: (context, provider, _) {
                      return FilledButton(
                        onPressed: provider.isLoading ? null : _submit,
                        child: Text(isEdit ? 'Simpan Perubahan' : 'Simpan Kos'),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
