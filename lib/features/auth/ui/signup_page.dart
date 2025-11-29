import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart'; // IMPORTANT
import '../data/auth_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../profile/data/profile_repository.dart';
import '../../profile/ui/profile_page.dart';

class SignupPage extends ConsumerStatefulWidget {
  const SignupPage({super.key});

  @override
  ConsumerState<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends ConsumerState<SignupPage> {
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  final confirmPassCtrl = TextEditingController();
  final usernameCtrl = TextEditingController();
  final bioCtrl = TextEditingController();

  bool loading = false;

  Future<void> _signup() async {
    // ✅ Basic validations
    if (emailCtrl.text.isEmpty ||
        passCtrl.text.isEmpty ||
        confirmPassCtrl.text.isEmpty ||
        usernameCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("All fields are required")),
      );
      return;
    }

    // ✅ Confirm password check
    if (passCtrl.text != confirmPassCtrl.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Passwords do not match")),
      );
      return;
    }

    setState(() => loading = true);

    try {
      final supabase = Supabase.instance.client;

      // 1️⃣ Create auth user
      final response = await supabase.auth.signUp(
        email: emailCtrl.text.trim(),
        password: passCtrl.text.trim(),
      );

      final user = response.user;
      if (user == null) {
        throw Exception("Signup failed");
      }

      // 2️⃣ Check username uniqueness
      final exists = await supabase
          .from('profiles')
          .select('id')
          .eq('username', usernameCtrl.text.trim());

      if (exists.isNotEmpty) {
        throw Exception("Username already taken");
      }

      // 3️⃣ Insert profile
      await supabase.from('profiles').insert({
        'id': user.id,
        'username': usernameCtrl.text.trim(),
        'bio': bioCtrl.text.trim(),
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Signup successful!")),
        );
        context.go('/login');
      }
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.toString())));
    }

    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFF3E3E3E),
      body: Stack(
        children: [
          // 🔵 Top gradient curve
          Positioned(
            top: -size.width * 0.6,
            left: -size.width * 0.2,
            right: -size.width * 0.2,
            child: Container(
              height: size.width,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [Color(0xFFE8C4A3), Color(0xFF6F5B4A)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ),

          // 🔵 Content
          SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 80),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Center(
                  child: Text(
                    "SignUp",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
                const SizedBox(height: 30),

                _label("Email"),
                _input(emailCtrl),

                _label("Username"),
                _input(usernameCtrl),

                _label("Bio"),
                _input(bioCtrl),

                _label("Password"),
                _input(passCtrl, obscure: true),

                _label("Confirm password"),
                _input(confirmPassCtrl, obscure: true),

                const SizedBox(height: 26),

                // 🔵 Button
                Center(
                  child: SizedBox(
                    width: 140,
                    height: 42,
                    child: ElevatedButton(
                      onPressed: loading ? null : _signup,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: loading
                          ? const CircularProgressIndicator()
                          : const Text("SignUp"),
                    ),
                  ),
                ),

                const SizedBox(height: 18),

                const Center(
                  child: Text(
                    "By clicking the sign up button,\n"
                    "you agree to our Terms and Conditions\n"
                    "and Privacy Policy",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white70,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(text, style: const TextStyle(color: Colors.white70)),
    );
  }

  Widget _input(TextEditingController controller, {bool obscure = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: controller,
        obscureText: obscure,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
