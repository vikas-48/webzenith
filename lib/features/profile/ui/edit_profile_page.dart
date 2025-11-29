import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/profile_repository.dart';
import 'package:go_router/go_router.dart';

class EditProfilePage extends ConsumerStatefulWidget {
  final String userId;

  const EditProfilePage({super.key, required this.userId});

  @override
  ConsumerState<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends ConsumerState<EditProfilePage> {
  final usernameCtrl = TextEditingController();
  final bioCtrl = TextEditingController();

  bool loading = false;

  @override
  Widget build(BuildContext context) {
    final profile = ref.watch(profileRepositoryProvider(widget.userId));

    return Scaffold(
      appBar: AppBar(title: const Text("Edit Profile")),
      body: profile.when(
        data: (data) {
          usernameCtrl.text = data["username"] ?? "";
          bioCtrl.text = data["bio"] ?? "";

          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                TextField(
                  controller: usernameCtrl,
                  decoration: const InputDecoration(labelText: "Username"),
                ),
                TextField(
                  controller: bioCtrl,
                  decoration: const InputDecoration(labelText: "Bio"),
                ),
                const SizedBox(height: 20),
                loading
                    ? const CircularProgressIndicator()
                    : ElevatedButton(
                        onPressed: () async {
                          setState(() => loading = true);

                          await ref
                              .read(profileRepositoryProvider(widget.userId)
                                  .notifier)
                              .updateProfile(
                                userId: widget.userId,
                                username: usernameCtrl.text,
                                bio: bioCtrl.text,
                              );

                          setState(() => loading = false);

                          context.pop();
                        },
                        child: const Text("Save"),
                      ),
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text("Error: $e")),
      ),
    );
  }
}
