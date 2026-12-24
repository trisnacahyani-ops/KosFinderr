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

  Future<List<Kos>> getMyKos(String ownerId) async {
    try {
      final response = await _client
          .from('kos')
          .select()
          .eq('owner_id', ownerId)
          .order('created_at', ascending: false);

      return (response as List<dynamic>)
          .map((item) => Kos.fromJson(item as Map<String, dynamic>))
          .toList();
    } on PostgrestException catch (e) {
      throw Exception('Gagal mengambil kos milik Anda: ${e.message}');
    } catch (_) {
      throw Exception('Terjadi kesalahan koneksi saat memuat kos milik Anda.');
    }
  }

  Future<void> createKos(Map<String, dynamic> data) async {
    try {
      await _client.from('kos').insert(data);
    } on PostgrestException catch (e) {
      throw Exception('Gagal menambahkan kos: ${e.message}');
    } catch (_) {
      throw Exception('Terjadi kesalahan koneksi saat menambahkan kos.');
    }
  }

  Future<void> updateKos(String id, Map<String, dynamic> data) async {
    try {
      await _client.from('kos').update(data).eq('id', id);
    } on PostgrestException catch (e) {
      throw Exception('Gagal mengubah kos: ${e.message}');
    } catch (_) {
      throw Exception('Terjadi kesalahan koneksi saat mengubah kos.');
    }
  }

  Future<void> deleteKos(String id) async {
    try {
      await _client.from('kos').delete().eq('id', id);
    } on PostgrestException catch (e) {
      throw Exception('Gagal menghapus kos: ${e.message}');
    } catch (_) {
      throw Exception('Terjadi kesalahan koneksi saat menghapus kos.');
    }
  }
}
