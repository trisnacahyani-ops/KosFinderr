import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/supabase_config.dart';
import '../providers/kos_provider.dart';
import '../widgets/kos_card.dart';
import 'kos_detail_screen.dart';

class KosListScreen extends StatelessWidget {
  const KosListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.home_work_rounded),
            SizedBox(width: 8),
            Text('KosFinder', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            onPressed: () => context.read<KosProvider>().refresh(),
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  decoration: const InputDecoration(
                    hintText: 'Cari berdasarkan area atau nama kos...',
                    prefixIcon: Icon(Icons.search_rounded),
                  ),
                  onChanged: (value) =>
                      context.read<KosProvider>().setSearchQuery(value),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: Consumer<KosProvider>(
                    builder: (context, provider, _) {
                      if (!SupabaseConfig.isConfigured) {
                        return const Center(
                          child: Text(
                            'Konfigurasi Supabase belum diisi. Pastikan file .env sudah lengkap.',
                            textAlign: TextAlign.center,
                          ),
                        );
                      }
                      if (provider.isLoading) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      if (provider.errorMessage != null) {
                        return Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(provider.errorMessage!),
                              const SizedBox(height: 12),
                              FilledButton(
                                onPressed: () => provider.refresh(),
                                child: const Text('Coba Lagi'),
                              ),
                            ],
                          ),
                        );
                      }
                      if (provider.isEmpty) {
                        return const Center(
                          child: Text('Data kos belum tersedia.'),
                        );
                      }

                      return RefreshIndicator(
                        onRefresh: provider.refresh,
                        child: ListView.separated(
                          itemCount: provider.kosList.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 12),
                          itemBuilder: (context, index) {
                            final kos = provider.kosList[index];
                            return KosCard(
                              kos: kos,
                              onDetailTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        KosDetailScreen(kosId: kos.id),
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
