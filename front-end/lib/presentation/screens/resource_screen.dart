import 'package:flutter/material.dart';

import '../widgets/saved_page_button.dart';

class ResourceScreen extends StatelessWidget {
  const ResourceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final arguments = ModalRoute.of(context)?.settings.arguments;
    final screenSize = MediaQuery
        .of(context)
        .size;
    final isWide = screenSize.width > 450;

    if (arguments is! Map) {
      return Scaffold(
        appBar: AppBar(title: const Text('An Error has Occurred')),
        body: const Center(child: Text('No resource data was provided.')),
      );
    }

    final row = Map<String, dynamic>.from(arguments);

    final name = row['resource_name']?.toString() ?? '';
    final description = row['resource_desc']?.toString() ?? '';
    final link = row['resource_link']?.toString().trim() ?? '';
    final category = row['lak_category']?.toString().trim() ?? '';
    final location = row['resource_location']?.toString().trim() ?? '';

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
        title: Text(
          name,
          style: TextStyle(
            color: Color(0xFF110C26),
            fontFamily: 'Inria Serif',
            fontSize: 22,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
        //actions: const [SavedPageButton(pageKey: 'get_involved')],
      ),
      body: Center(
        child: Container(
          width: isWide ? 400 : screenSize.width,
          height: screenSize.height,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: ListView(
            physics: const BouncingScrollPhysics(),
            children: [
              const SizedBox(height: 12),

              // Description card
              Container(
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.all(18),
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'About',
                      style: TextStyle(
                        color: Color(0xFF110C26),
                        fontFamily: 'Inria Serif',
                        fontSize: 19,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      description,
                      style: const TextStyle(
                        color: Color(0xFF747688),
                        fontFamily: 'Alata',
                        fontSize: 14,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),

              if (category.isNotEmpty)
                _buildInfoCard(
                  icon: Icons.category_outlined,
                  label: 'Category',
                  value: category,
                ),

              if (link.isNotEmpty)
                _buildInfoCard(
                  icon: Icons.link,
                  label: 'Link',
                  value: link,
                ),

              if (location.isNotEmpty)
                _buildInfoCard(
                  icon: Icons.location_on_outlined,
                  label: 'Location',
                  value: location,
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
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
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: const Color(0xFFFFCD6B),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: const Color(0xFF110C26),
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: Color(0xFF747688),
                    fontFamily: 'Alata',
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    color: Color(0xFF110C26),
                    fontFamily: 'Alata',
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
//       body: Center(
//         child: Container(
//           width: isWide ? 400 : screenSize.width,
//           height: screenSize.height,
//           padding: const EdgeInsets.symmetric(horizontal: 16.0),
//           child: ListView(
//             physics: const BouncingScrollPhysics(),
//             children: [
//               const SizedBox(height: 12),
//
//               // // 1. Handshake/Student Jobs
//               // _buildCategoryCard(
//               //   title: 'Handshake/Student Jobs',
//               //   subtitle: 'On and off-campus roles',
//               //   imagePath: 'assets/handshake.png',
//               //   onTap: () {},
//               // ),
//               //
//               // // 2. Financial Aid
//               // _buildCategoryCard(
//               //   title: 'Financial Aid',
//               //   subtitle: 'Room 111 Mandelle Hall',
//               //   imagePath: 'assets/financial_aid.png',
//               //   onTap: () {},
//               // ),
//               //
//               // // 3. Hornet HQ
//               // _buildCategoryCard(
//               //   title: 'Hornet HQ',
//               //   subtitle: 'Academic planning & portal',
//               //   imagePath: 'assets/hornet_hq.png',
//               //   onTap: () {},
//               // ),
//               //
//               // // 4. CCPD
//               // _buildCategoryCard(
//               //   title: 'CCPD - Center for Career and Professional Development',
//               //   subtitle: 'Room 102 Dewing Hall',
//               //   imagePath: 'assets/ccpd.png',
//               //   onTap: () {},
//               // ),
//               //
//               // // 5. CCE
//               // _buildCategoryCard(
//               //   title: 'CCE - Center for Civic Engagement',
//               //   subtitle: 'Room 004 Dewing Hall',
//               //   imagePath: 'assets/cce.png',
//               //   onTap: () {},
//               // ),
//               //
//               // // 6. Social Justice
//               // _buildCategoryCard(
//               //   title: 'Social Justice',
//               //   subtitle: 'Arcus Center',
//               //   imagePath: 'assets/social_justice.png',
//               //   onTap: () {},
//               // ),
//
//               const SizedBox(height: 24),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }