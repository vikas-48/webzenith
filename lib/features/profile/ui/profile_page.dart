import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart'; // REQUIRED
import '../data/profile_repository.dart';
import 'edit_profile_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfilePage extends ConsumerWidget {
  final String userId;

  const ProfilePage({super.key, required this.userId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileRepositoryProvider(userId));

    return Scaffold(
      backgroundColor: Colors.black,
      body: profile.when(
        data: (data) {
          return Column(
            children: [
              const SizedBox(height: 50),

              // 🔹 Top bar: Back button + title
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    // ✅ Back button (left)
                    IconButton(
                      icon:
                          const Icon(Icons.arrow_back_ios, color: Colors.white),
                      onPressed: () => context.pop(),
                    ),

                    const Spacer(),

                    // ✅ Title
                    const Text(
                      "PROFILE",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        letterSpacing: 1.5,
                      ),
                    ),

                    const Spacer(),

                    // ✅ Logout button (right)
                    IconButton(
                      icon: const Icon(Icons.logout, color: Color(0xFFE8C4A3)),
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            backgroundColor: Colors.grey.shade900,
                            title: const Text(
                              "Logout",
                              style: TextStyle(color: Colors.white),
                            ),
                            content: const Text(
                              "Do you really want to logout?",
                              style: TextStyle(color: Colors.white70),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(ctx),
                                child: const Text("Cancel"),
                              ),
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(ctx);
                                  _logout(context);
                                },
                                child: const Text(
                                  "Logout",
                                  style: TextStyle(color: Color(0xFFE8C4A3)),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // 🔹 Avatar + edit
              Stack(
                alignment: Alignment.bottomRight,
                children: [
                  CircleAvatar(
                    radius: 70,
                    backgroundColor: Colors.grey.shade200,
                    backgroundImage: data["avatar_url"] != null
                        ? NetworkImage(data["avatar_url"])
                        : null,
                    child: data["avatar_url"] == null
                        ? const Icon(
                            Icons.person_2,
                            size: 70,
                            color: Colors.indigo,
                          )
                        : null,
                  ),
                  Positioned(
                    bottom: 6,
                    right: 6,
                    child: GestureDetector(
                      // onTap: () {
                      //   context.push('/edit-profile/$userId');
                      // },
                      child: CircleAvatar(
                        radius: 18,
                        backgroundColor: const Color(0xFFE8C4A3),
                        child: const Icon(
                          Icons.edit,
                          size: 18,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  )
                ],
              ),

              const SizedBox(height: 18),

              // ✅ Email instead of name
              Text(
                "@${data["username"] ?? "username"}",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              ),

              const SizedBox(height: 6),

              // 🔹 Username
              Text(
                data["bio"] ?? "BIO",
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 28),

              // 🔹 My Posts
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "My Posts",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // 🔹 Posts container
              Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 18),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade800,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: UserPostsList(userId: userId),
                ),
              ),

              const SizedBox(height: 16),
            ],
          );
        },
        loading: () =>
            const Center(child: CircularProgressIndicator(color: Colors.white)),
        error: (e, _) => Center(
          child: Text(
            "Error: $e",
            style: const TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
  }
}

class UserPostsList extends ConsumerWidget {
  final String userId;

  const UserPostsList({super.key, required this.userId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.read(profileRepositoryProvider(userId).notifier);

    return FutureBuilder(
      future: repo.loadUserPosts(userId),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(
            child: CircularProgressIndicator(color: Colors.white),
          );
        }

        final posts = snapshot.data!;
        if (posts.isEmpty) {
          return const Center(
            child: Text(
              "No posts yet",
              style: TextStyle(color: Colors.white70),
            ),
          );
        }

        return ListView.builder(
          itemCount: posts.length,
          itemBuilder: (context, i) {
            final post = posts[i];
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    post["image_url"],
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 8),
                if (post["caption"] != null)
                  Text(
                    post["caption"],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                    ),
                  ),
                const SizedBox(height: 12),
              ],
            );
          },
        );
      },
    );
  }
}

Future<void> _logout(BuildContext context) async {
  final supabase = Supabase.instance.client;

  try {
    await supabase.auth.signOut();

    if (context.mounted) {
      context.go('/login');
    }
  } catch (e) {
    debugPrint("Logout error: $e");

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Logout failed: $e")),
      );
    }
  }
}
