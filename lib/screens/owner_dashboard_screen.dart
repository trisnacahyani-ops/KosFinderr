import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/kos_provider.dart';
import 'kos_form_screen.dart';

class OwnerDashboardScreen extends StatefulWidget {
  const OwnerDashboardScreen({super.key});

  @override
  State<OwnerDashboardScreen> createState() => _OwnerDashboardScreenState();
}

class _OwnerDashboardScreenState extends State<OwnerDashboardScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final ownerId = context.read<AuthProvider>().currentUser?.id;
      if (ownerId != null) {
        context.read<KosProvider>().fetchMyKos(ownerId);
      }
    });
  }

  Future<void> _confirmDelete(String kosId, String kosName, String ownerId) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus Kos'),
        content: Text('Yakin ingin menghapus "$kosName"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
    if (confirmed == true && mounted) {
      await context.read<KosProvider>().deleteKos(kosId, ownerId);
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final ownerId = auth.currentUser?.id;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard Pemilik Kos'),
        actions: [
          IconButton(
            tooltip: 'Logout',
            icon: const Icon(Icons.logout_rounded),
            onPressed: () async {
              await auth.logout();
              if (context.mounted) Navigator.pop(context);
            },
          ),
        ],
      ),
      floatingActionButton: ownerId == null
          ? null
          : FloatingActionButton.extended(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const KosFormScreen()),
                );
              },
              icon: const Icon(Icons.add),
              label: const Text('Tambah Kos'),
            ),
      body: ownerId == null
          ? const Center(child: Text('Silakan login terlebih dahulu.'))
          : Consumer<KosProvider>(
              builder: (context, provider, _) {
                if (provider.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (provider.myKosList.isEmpty) {
                  return const Center(
                    child: Text('Anda belum memiliki data kos.'),
                  );
                }

                return Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 900),
                    child: ListView.separated(
                      padding: const EdgeInsets.all(16),
                      itemCount: provider.myKosList.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final kos = provider.myKosList[index];
                        return Card(
                          child: ListTile(
                            title: Text(kos.name),
                            subtitle: Text(
                              '${kos.area} • ${kos.availableRooms > 0 ? '${kos.availableRooms} kamar' : 'Penuh'}',
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  tooltip: 'Kurangi Kamar',
                                  icon: const Icon(Icons.remove_circle_outline),
                                  onPressed: kos.availableRooms > 0
                                      ? () => provider.updateKos(
                                            kos.id,
                                            {
                                              'available_rooms':
                                                  kos.availableRooms - 1,
                                            },
                                            ownerId,
                                          )
                                      : null,
                                ),
                                IconButton(
                                  tooltip: 'Tambah Kamar',
                                  icon: const Icon(Icons.add_circle_outline),
                                  onPressed: () => provider.updateKos(
                                    kos.id,
                                    {'available_rooms': kos.availableRooms + 1},
                                    ownerId,
                                  ),
                                ),
                                IconButton(
                                  tooltip: 'Edit',
                                  icon: const Icon(Icons.edit_outlined),
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => KosFormScreen(kos: kos),
                                      ),
                                    );
                                  },
                                ),
                                IconButton(
                                  tooltip: 'Hapus',
                                  icon: const Icon(Icons.delete_outline),
                                  onPressed: () =>
                                      _confirmDelete(kos.id, kos.name, ownerId),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}
