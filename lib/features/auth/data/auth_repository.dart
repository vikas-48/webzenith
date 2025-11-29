import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'auth_repository.g.dart';

@riverpod
class AuthRepository extends _$AuthRepository {
  SupabaseClient get _client => Supabase.instance.client;

  @override
  void build() {}

  Future<User> signUp(
      String email, String password, String username, String bio) async {
    final supabase = Supabase.instance.client;

    // 1️⃣ Create user in auth
    final response = await supabase.auth.signUp(
      email: email,
      password: password,
    );

    final user = response.user;
    if (user == null) throw Exception("Signup failed");

    // 2️⃣ Insert profile row
    await supabase.from('profiles').insert({
      'id': user.id,
      'username': username,
      'bio': bio,
    });

    return user;
  }

  Future<void> signIn(String email, String password) async {
    try {
      await _client.auth.signInWithPassword(
        email: email,
        password: password,
      );
    } on AuthException catch (e) {
      throw e.message;
    } catch (e) {
      throw "Unexpected error: $e";
    }
  }

  Future<void> signOut() async {
    try {
      await _client.auth.signOut();
    } catch (e) {
      throw "Unexpected error: $e";
    }
  }
}
