import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/supabase_config.dart';
import '../providers/auth_provider.dart';
import '../providers/kos_provider.dart';
import '../widgets/kos_card.dart';
import '../widgets/kos_filter_bar.dart';
import 'kos_detail_screen.dart';
import 'login_screen.dart';
import 'owner_dashboard_screen.dart';

class KosListScreen extends StatelessWidget {
  const KosListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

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
          if (auth.isLoggedIn) ...[
            TextButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const OwnerDashboardScreen(),
                  ),
                );
              },
              icon: const Icon(Icons.dashboard_outlined),
              label: const Text('Dashboard'),
            ),
            IconButton(
              tooltip: 'Logout',
              onPressed: () => auth.logout(),
              icon: const Icon(Icons.logout_rounded),
            ),
          ] else
            TextButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                );
              },
              icon: const Icon(Icons.login_rounded),
              label: const Text('Masuk Pemilik'),
            ),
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
                Consumer<KosProvider>(
                  builder: (context, provider, _) {
                    return KosFilterBar(
                      maxPrice: provider.maxPrice,
                      onSearchChanged: provider.setSearchQuery,
                      onMaxPriceChanged: provider.setMaxPrice,
                    );
                  },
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
                          child: Text(
                            'Tidak ada kos yang sesuai pencarian atau filter.',
                          ),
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
