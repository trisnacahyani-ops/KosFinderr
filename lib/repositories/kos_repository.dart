import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/kos.dart';

class KosRepository {
  SupabaseClient get _client => Supabase.instance.client;

  Future<List<Kos>> getKosList() async {
    try {
      final response = await _client
          .from('kos')
          .select()
          .order('created_at', ascending: false);

      return (response as List<dynamic>)
          .map((item) => Kos.fromJson(item as Map<String, dynamic>))
          .toList();
    } on PostgrestException catch (e) {
      throw Exception('Gagal mengambil daftar kos: ${e.message}');
    } catch (e) {
      throw Exception('Terjadi kesalahan koneksi saat memuat daftar kos.');
    }
  }

  Future<Kos?> getKosById(String id) async {
    try {
      final response = await _client
          .from('kos')
          .select()
          .eq('id', id)
          .maybeSingle();

      if (response == null) return null;
      return Kos.fromJson(response);
    } on PostgrestException catch (e) {
      throw Exception('Gagal mengambil detail kos: ${e.message}');
    } catch (e) {
      throw Exception('Terjadi kesalahan koneksi saat memuat detail kos.');
    }
  }
}
