import 'package:flutter/material.dart';

class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final isWide = screenSize.width > 450;

    // Sample data list matching the Collection slots from your Figma layout
    final List<Map<String, String>> collections = [
      {'name': 'Favorite Events', 'count': '12 items'},
      {'name': 'Campus Spots', 'count': '5 items'},
      {'name': 'Academic Links', 'count': '8 items'},
      {'name': 'Student Orgs', 'count': '4 items'},
    ];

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
          'Saved',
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
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 12),
              
              // Dynamic Section Subheader
              const Text(
                'Collections',
                style: TextStyle(
                  color: Color(0xFF110C26),
                  fontSize: 20,
                  fontFamily: 'Inria Serif',
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 16),

              // CLEAN 2-COLUMN GRID SYSTEM FOR COLLECTIONS
              Expanded(
                child: GridView.builder(
                  physics: const BouncingScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, // Forces exactly two collection items per row
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 16,
                    childAspectRatio: 0.85, // Perfect ratio scaling for 164x110 assets
                  ),
                  itemCount: collections.length,
                  itemBuilder: (context, index) {
                    final item = collections[index];
                    return _buildCollectionCard(
                      name: item['name']!,
                      count: item['count']!,
                      imagePath: 'assets/images/saved_collection_$index.png',
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // REUSABLE GRID ELEMENT COMPONENT
  Widget _buildCollectionCard({
    required String name,
    required String count,
    required String imagePath,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0F575C8A),
            blurRadius: 12,
            offset: Offset(0, 4),
          )
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          // Open collection logic goes here
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Image Box (Mirroring your Figma placeholder blue tint color 0x0F0821FF)
            Expanded(
              child: Container(
                width: double.infinity,
                color: const Color(0xFF0821FF).withValues(alpha: 0.06), 
                child: Image.asset(
                  imagePath,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    // Falls back cleanly to a dynamic visual icon if PNG isn't in folder yet
                    return const Center(
                      child: Icon(Icons.folder_special_outlined, color: Color(0xFFFFCD6B), size: 36),
                    );
                  },
                ),
              ),
            ),
            
            // Bottom Information Labels Block
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontFamily: 'Inria Serif',
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    count,
                    style: const TextStyle(
                      color: Color(0xFF747688),
                      fontSize: 12,
                      fontFamily: 'Alata',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
