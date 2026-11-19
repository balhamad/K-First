import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Map<String, dynamic>? _profile;
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final user = Supabase.instance.client.auth.currentUser;
      if (user == null) {
        throw Exception('You must be signed in to view your profile.');
      }

      final profile = await Supabase.instance.client
          .from('profiles')
          .select('first_name, last_name, date_of_birth, dorm')
          .eq('id', user.id)
          .maybeSingle();

      if (profile == null) {
        throw Exception('Your profile could not be found.');
      }

      if (!mounted) return;
      setState(() {
        _profile = profile;
        _isLoading = false;
      });
    } on Exception catch (error) {
      if (!mounted) return;
      setState(() {
        _error = 'Could not load your profile: $error';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final isWide = screenSize.width > 450;
    final user = Supabase.instance.client.auth.currentUser;
    final profile = _profile;
    final firstName = profile?['first_name'] as String? ?? '';
    final lastName = profile?['last_name'] as String? ?? '';
    final name = '$firstName $lastName'.trim();
    final dateOfBirth = profile?['date_of_birth'] as String?;
    final dorm = profile?['dorm'] as String?;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Color(0xFF110C26),
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Profile',
          style: TextStyle(
            color: Color(0xFF110C26),
            fontFamily: 'Inria Serif',
            fontSize: 22,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Container(
          width: isWide ? 400 : screenSize.width,
          height: screenSize.height,
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: _isLoading
              ? const Center(child: CircularProgressIndicator())
              : _error != null
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(_error!, textAlign: TextAlign.center),
                      const SizedBox(height: 12),
                      TextButton(
                        onPressed: _loadProfile,
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 24),

                    // 1. CIRCULAR PROFILE AVATAR COMPONENT (ShapeDecoration OvalBorder from Figma)
                    Container(
                      width: 130,
                      height: 130,
                      decoration: BoxDecoration(
                        color: const Color(
                          0xFFD9D9D9,
                        ), // Light grey base placeholder color
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFFFFCD6B),
                          width: 3,
                        ), // Collegiate accent ring
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x1F575C8A),
                            blurRadius: 16,
                            offset: Offset(0, 8),
                          ),
                        ],
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Image.asset(
                        'assets/images/profile_avatar.png', // Ensure this file matches your directory name
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          // Graceful vector fallback silhouette icon if user avatar image is missing
                          return const Icon(
                            Icons.person_pin,
                            size: 76,
                            color: Color(0xFF747688),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 16),

                    // 2. USER DISPLAY NAME TEXT
                    Text(
                      name.isEmpty ? 'Name not provided' : name,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 28,
                        fontFamily: 'Inria Serif',
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      user?.email ?? 'Email unavailable',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Color(0xFF747688),
                        fontSize: 14,
                        fontFamily: 'Alata',
                      ),
                    ),
                    const SizedBox(height: 36),

                    // 3. PROFILE METADATA SECTION (Refactored Column from Figma Layout Data)
                    _buildProfileTile(
                      icon: Icons.home_work_outlined,
                      label: 'Housing',
                      trailingText: dorm == null || dorm.isEmpty
                          ? 'Not provided'
                          : dorm,
                      onTap: () {
                        Navigator.pushNamed(context, '/living_at_k');
                      },
                    ),
                    _buildProfileTile(
                      icon: Icons.cake_outlined,
                      label: 'Date of birth',
                      trailingText: dateOfBirth == null || dateOfBirth.isEmpty
                          ? 'Not provided'
                          : dateOfBirth,
                    ),
                    _buildProfileTile(
                      icon: Icons.bookmark_border_outlined,
                      label: 'Saved Collections',
                      trailingText: '',
                      onTap: () {
                        Navigator.pushNamed(context, '/saved');
                      },
                    ),

                    const Spacer(),

                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Color(0xFFE4DEDE)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () async {
                          try {
                            await Supabase.instance.client.auth.signOut();
                            if (context.mounted) {
                              Navigator.pushNamedAndRemoveUntil(
                                context,
                                '/',
                                (_) => false,
                              );
                            }
                          } on AuthException catch (error) {
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(error.message)),
                              );
                            }
                          } on Exception catch (error) {
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Could not sign out: $error'),
                                ),
                              );
                            }
                          }
                        },
                        child: const Text(
                          'SIGN OUT',
                          style: TextStyle(
                            color: Colors.redAccent,
                            fontFamily: 'Alata',
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.1,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: MediaQuery.of(context).padding.bottom + 16,
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildProfileTile({
    required IconData icon,
    required String label,
    required String trailingText,
    VoidCallback? onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF0F0F0)),
      ),
      child: ListTile(
        onTap: onTap,
        dense: true,
        leading: Icon(icon, color: const Color(0xFF110C26), size: 22),
        title: Text(
          label,
          style: const TextStyle(
            color: Colors.black,
            fontSize: 16,
            fontFamily: 'Inria Serif',
            fontWeight: FontWeight.w700,
          ),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (trailingText.isNotEmpty)
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 140),
                child: Text(
                  trailingText,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFF747688),
                    fontFamily: 'Alata',
                    fontSize: 14,
                  ),
                ),
              ),
            if (onTap != null) ...[
              const SizedBox(width: 6),
              const Icon(
                Icons.arrow_forward_ios,
                size: 12,
                color: Color(0xFF747688),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
