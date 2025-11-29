import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'feed_repository.g.dart';

@riverpod
class FeedRepository extends _$FeedRepository {
  SupabaseClient get _client => Supabase.instance.client;

  @override
  Future<List<Map<String, dynamic>>> build() async {
    final response = await _client
        .from('posts')
        .select(
            'id, image_url, caption, created_at, profiles(username, avatar_url)')
        .order('created_at', ascending: false);

    return List<Map<String, dynamic>>.from(response);
  }

  /// Refresh posts
  Future<void> refresh() async {
    ref.invalidateSelf();
  }
}
