import 'package:supabase_flutter/supabase_flutter.dart';

class AuthRepository {
  SupabaseClient get _client => Supabase.instance.client;

  User? get currentUser => _client.auth.currentUser;

  Future<User?> register({
    required String email,
    required String password,
    required String fullName,
    String? phone,
  }) async {
    try {
      final response = await _client.auth.signUp(
        email: email,
        password: password,
      );
      final user = response.user;
      if (user != null) {
        await _client.from('profiles').upsert({
          'id': user.id,
          'full_name': fullName,
          'phone': phone,
        });
      }
      return user;
    } on AuthException catch (e) {
      throw Exception('Registrasi gagal: ${e.message}');
    } on PostgrestException catch (e) {
      throw Exception('Gagal menyimpan profil: ${e.message}');
    } catch (_) {
      throw Exception('Terjadi kesalahan koneksi saat registrasi.');
    }
  }

  Future<User?> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _client.auth.signInWithPassword(
        email: email,
        password: password,
      );
      return response.user;
    } on AuthException catch (e) {
      throw Exception('Login gagal: ${e.message}');
    } catch (_) {
      throw Exception('Terjadi kesalahan koneksi saat login.');
    }
  }

  Future<void> logout() async {
    try {
      await _client.auth.signOut();
    } on AuthException catch (e) {
      throw Exception('Logout gagal: ${e.message}');
    } catch (_) {
      throw Exception('Terjadi kesalahan saat logout.');
    }
  }
}
