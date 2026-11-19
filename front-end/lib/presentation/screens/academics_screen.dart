import 'package:flutter/material.dart';

import '../widgets/saved_page_button.dart';

class AcademicsScreen extends StatelessWidget {
  const AcademicsScreen({super.key});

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
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Color(0xFF110C26),
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Academics',
          style: TextStyle(
            color: Color(0xFF110C26),
            fontFamily: 'Inria Serif',
            fontSize: 22,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
        actions: const [SavedPageButton(pageKey: 'academics')],
      ),
      body: Center(
        child: Container(
          width: isWide ? 400 : screenSize.width,
          height: screenSize.height,
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: ListView(
            physics: const BouncingScrollPhysics(),
            children: [
              const SizedBox(height: 12),

              // 1. Departments Card
              _buildCategoryCard(
                title: 'Departments',
                subtitle: 'Academic Buildings',
                imagePath: 'assets/departments.png',
                onTap: () {},
              ),

              // 2. Calendar Card
              _buildCategoryCard(
                title: 'Calendar',
                subtitle: 'Academic Calendar',
                imagePath: 'assets/calendar.png',
                onTap: () {},
              ),

              // 3. The Faculty Card
              _buildCategoryCard(
                title: 'The Faculty',
                subtitle: 'Office/Contacts',
                imagePath: 'assets/faculty.png',
                onTap: () {},
              ),

              // 4. Student Forms Card
              _buildCategoryCard(
                title: 'Student Forms',
                subtitle: 'Mandelle Hall',
                imagePath: 'assets/forms.png',
                onTap: () {},
              ),

              // 5. Library Card
              _buildCategoryCard(
                title: 'Library',
                subtitle: '150 Thompson St',
                imagePath: 'assets/library.png',
                onTap: () {},
              ),

              // 6. Graduation Requirements Card
              _buildCategoryCard(
                title: 'Graduation Requirements',
                subtitle: 'Department Heads',
                imagePath: 'assets/graduation_requirements.png',
                onTap: () {},
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  // REUSABLE CARD CONTAINER COMPONENT
  Widget _buildCategoryCard({
    required String title,
    required String subtitle,
    required String imagePath,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0F575C8A),
            blurRadius: 20,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                // Stylized yellow/orange asset accent background block
                Container(
                  width: 84,
                  height: 84,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFCD6B),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Image.asset(
                    imagePath,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.school_outlined,
                        color: Colors.white,
                      );
                    },
                  ),
                ),
                const SizedBox(width: 16),

                // Content description text fields
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Color(0xFF110C26),
                          fontSize: 15,
                          fontFamily: 'Alata',
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Color(0xFF747688),
                          fontSize: 13,
                          fontFamily: 'Alata',
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios,
                  color: Color(0xFF747688),
                  size: 14,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
