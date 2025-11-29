import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'profile_repository.g.dart';

@riverpod
class ProfileRepository extends _$ProfileRepository {
  SupabaseClient get _client => Supabase.instance.client;

  @override
  Future<Map<String, dynamic>> build(String userId) async {
    final response =
        await _client.from('profiles').select().eq('id', userId).single();

    return Map<String, dynamic>.from(response);
  }

  /// Update username and bio
  Future<void> updateProfile({
    required String userId,
    required String username,
    required String bio,
  }) async {
    await _client.from('profiles').update({
      'username': username,
      'bio': bio,
    }).eq('id', userId);

    ref.invalidateSelf(); // refresh profile
  }

  /// Fetch user's posts
  Future<List<Map<String, dynamic>>> loadUserPosts(String userId) async {
    final response = await _client
        .from('posts')
        .select()
        .eq('user_id', userId)
        .order('created_at', ascending: false);

    return List<Map<String, dynamic>>.from(response);
  }
}
