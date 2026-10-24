import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final isWide = screenSize.width > 450;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Color(0xFF110C26), size: 20),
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 24),

              // 1. CIRCULAR PROFILE AVATAR COMPONENT (ShapeDecoration OvalBorder from Figma)
              Container(
                width: 130,
                height: 130,
                decoration: BoxDecoration(
                  color: const Color(0xFFD9D9D9), // Light grey base placeholder color
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFFFFCD6B), width: 3), // Collegiate accent ring
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x1F575C8A),
                      blurRadius: 16,
                      offset: Offset(0, 8),
                    )
                  ],
                ),
                clipBehavior: Clip.antiAlias,
                child: Image.asset(
                  'assets/images/profile_avatar.png', // Ensure this file matches your directory name
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    // Graceful vector fallback silhouette icon if user avatar image is missing
                    return const Icon(Icons.person_pin, size: 76, color: Color(0xFF747688));
                  },
                ),
              ),
              const SizedBox(height: 16),

              // 2. USER DISPLAY NAME TEXT
              const Text(
                'Kalamazoo Student',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 28,
                  fontFamily: 'Inria Serif',
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Text(
                'k23xx01@kzoo.edu',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF747688),
                  fontSize: 14,
                  fontFamily: 'Alata',
                ),
              ),
              const SizedBox(height: 36),

              // 3. PROFILE METADATA SECTION (Refactored Column from Figma Layout Data)
              _buildProfileTile(
                icon: Icons.school_outlined,
                label: 'Major',
                trailingText: 'Computer Science',
              ),
              _buildProfileTile(
                icon: Icons.home_work_outlined,
                label: 'Housing',
                trailingText: 'Hoben Hall',
                onTap: () {
                  // Connect direct quick link to living view if desired
                  Navigator.pushNamed(context, '/living_at_k');
                },
              ),
              _buildProfileTile(
                icon: Icons.bookmark_border_outlined,
                label: 'Saved Collections',
                trailingText: '4 Folders',
                onTap: () {
                  // Connect direct quick link to saved view
                  Navigator.pushNamed(context, '/saved');
                },
              ),
              
              const Spacer(),
              
              // Log Out Utility Trigger Action Button Box
              SizedBox(
                width: double.infinity,
                height: 52,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xFFE4DEDE)),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () {
                    // Clears route architecture stack back to security check layout gateway
                    Navigator.pushReplacementNamed(context, '/signin');
                  },
                  child: const Text(
                    'SIGN OUT',
                    style: TextStyle(color: Colors.redAccent, fontFamily: 'Alata', fontWeight: FontWeight.bold, letterSpacing: 1.1),
                  ),
                ),
              ),
              SizedBox(height: MediaQuery.of(context).padding.bottom + 16),
            ],
          ),
        ),
      ),
    );
  }

  // TILE CONTAINER HELPER BUILDER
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
            Text(
              trailingText,
              style: const TextStyle(color: Color(0xFF747688), fontFamily: 'Alata', fontSize: 14),
            ),
            if (onTap != null) ...[
              const SizedBox(width: 6),
              const Icon(Icons.arrow_forward_ios, size: 12, color: Color(0xFF747688)),
            ]
          ],
        ),
      ),
    );
  }
}
