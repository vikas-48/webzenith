import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../data/feed_repository.dart';

final feedProvider = FutureProvider<List<Map<String, dynamic>>>((ref) async {
  final supabase = Supabase.instance.client;

  final result = await supabase
      .from('posts')
      .select('*, profiles(username, avatar_url)')
      .order('created_at', ascending: false);

  return result;
});

class FeedPage extends ConsumerWidget {
  const FeedPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final postsAsync = ref.watch(feedProvider);

    return Scaffold(
      backgroundColor: Colors.black,

      // ✅ Custom top bar (instead of AppBar)
      body: Column(
        children: [
          const SizedBox(height: 50),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                const Text(
                  "HomePage",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.person, color: Colors.white),
                  onPressed: () {
                    final userId =
                        Supabase.instance.client.auth.currentUser!.id;
                    context.push('/profile/$userId');
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          // ✅ Feed content
          Expanded(
            child: postsAsync.when(
              data: (data) {
                if (data.isEmpty) {
                  return const Center(
                    child: Text(
                      "No posts yet",
                      style: TextStyle(color: Colors.white70),
                    ),
                  );
                }

                return RefreshIndicator(
                  color: const Color(0xFFE8C4A3),
                  onRefresh: () async {
                    ref.refresh(feedProvider);
                  },
                  child: ListView.builder(
                    padding: const EdgeInsets.only(bottom: 80),
                    itemCount: data.length,
                    itemBuilder: (context, i) {
                      final post = data[i];

                      final caption = post['caption'] ?? "";
                      final imageUrl = post['image_url'];
                      final timestamp = DateTime.parse(post['created_at']);
                      final userId = post['user_id'];

                      final profile = post['profiles'];
                      final username = profile?['username'] ?? "Unknown";
                      final avatarUrl = profile?['avatar_url'];

                      return Container(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 10),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade900,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // 🔹 Header
                            ListTile(
                              leading: CircleAvatar(
                                backgroundColor: Colors.grey.shade700,
                                backgroundImage: avatarUrl != null
                                    ? NetworkImage(avatarUrl)
                                    : null,
                                child: avatarUrl == null
                                    ? const Icon(Icons.person,
                                        color: Colors.white)
                                    : null,
                              ),
                              title: GestureDetector(
                                onTap: () {
                                  context.push('/profile/$userId');
                                },
                                child: Text(
                                  username,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              subtitle: Text(
                                "${timestamp.day}/${timestamp.month}/${timestamp.year}",
                                style: const TextStyle(color: Colors.white70),
                              ),
                            ),

                            // 🔹 Image
                            ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: AspectRatio(
                                aspectRatio: 1 / 1,
                                child: Image.network(
                                  imageUrl,
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                  loadingBuilder:
                                      (context, child, loadingProgress) {
                                    if (loadingProgress == null) {
                                      return child;
                                    }
                                    return const Center(
                                      child: CircularProgressIndicator(
                                        color: Color(0xFFE8C4A3),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),

                            // 🔹 Caption
                            if (caption.isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: Text(
                                  caption,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      );
                    },
                  ),
                );
              },
              loading: () => const Center(
                child: CircularProgressIndicator(
                  color: Color(0xFFE8C4A3),
                ),
              ),
              error: (e, _) => Center(
                child: Text(
                  "Error: $e",
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),

      // ✅ Floating Action Button
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFE8C4A3),
        onPressed: () => context.push('/create-post'),
        child: const Icon(Icons.add, color: Colors.black),
      ),
    );
  }
}
