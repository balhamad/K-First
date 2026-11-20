import 'package:flutter/material.dart';
import '../widgets/saved_page_button.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

typedef LivingAtKRows = List<Map<String, dynamic>>;

Future<LivingAtKRows> _loadRows() async {
  debugPrint('Loading Living at K Rows');

  final client = Supabase.instance.client;

  debugPrint('Active session: ${client.auth.currentSession != null}',);
  debugPrint('Current user loaded: ${client.auth.currentUser != null}',);

  final rows = await client.from('Living at K').select()
      .order('id', ascending:true).order('resource_name', ascending:true);

  debugPrint('Living at K row count: ${rows.length}');
  debugPrint('First row: ${rows.isEmpty ? 'none' : rows.first}');

  return rows;
}

class LivingAtKScreen extends StatelessWidget {
  LivingAtKScreen({super.key}) : _livingAtKFuture = _loadRows();

  final Future<LivingAtKRows> _livingAtKFuture;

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
          'Living at K',
          style: TextStyle(
            color: Color(0xFF110C26),
            fontFamily: 'Inria Serif',
            fontSize: 22,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
        actions: const [SavedPageButton(pageKey: 'living_at_k')],
      ),
      body: Center(
        child: Container(
          width: isWide ? 400 : screenSize.width,
          height: screenSize.height,
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: FutureBuilder<LivingAtKRows>(
            future: _livingAtKFuture,
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return Center(child: Text('Error loading cards ${snapshot.error}'));
              }
              if (!snapshot.hasData) {
                return const Center(child: CircularProgressIndicator());
              }

              final rows = snapshot.data!;

              return ListView(
                physics: const BouncingScrollPhysics(),
                children: [
                  const SizedBox(height: 12),

                  if (rows.isEmpty)
                    const Center(child: Text('No cards found.')),

                  ...rows.map((row) {
                    return _buildCategoryCard(
                      title: row['resource_name']?.toString() ?? 'Untitled',
                      subtitle: row['resource_desc']?.toString() ?? '',
                      imagePath: row['resource_icon_url']?.toString() ?? '',
                      onTap: () => Navigator.pushNamed(
                        context,
                        '/resource',
                        arguments: row,
                      ),
                    );
                  },
                  ),
                ],
              );
            },
          ),
          // child: ListView(
          //   physics: const BouncingScrollPhysics(),
          //   children: [
          //     const SizedBox(height: 12),
          //
          //     // 1. Housing/Residential Life
          //     _buildCategoryCard(
          //       title: 'Housing/Residential Life',
          //       subtitle: 'Dorms',
          //       imagePath: 'assets/dorms_housing.png',
          //       onTap: () {},
          //     ),
          //
          //     // 2. Dining
          //     _buildCategoryCard(
          //       title: 'Dining',
          //       subtitle: 'Locations/Hours',
          //       imagePath: 'assets/dining.png',
          //       onTap: () {},
          //     ),
          //
          //     // 3. Safety
          //     _buildCategoryCard(
          //       title: 'Safety',
          //       subtitle: 'K-Alerts',
          //       imagePath: 'assets/safety.png',
          //       onTap: () {},
          //     ),
          //
          //     // 4. Health Center
          //     _buildCategoryCard(
          //       title: 'Health Center',
          //       subtitle: 'Insurance/Counseling',
          //       imagePath: 'assets/health_center.png',
          //       onTap: () {},
          //     ),
          //
          //     // 5. Academic Support
          //     _buildCategoryCard(
          //       title: 'Academic Support',
          //       subtitle: 'TA/Peer Support',
          //       imagePath: 'assets/academic_support.png',
          //       onTap: () {},
          //     ),
          //
          //     // 6. Moving-in
          //     _buildCategoryCard(
          //       title: 'Moving-in',
          //       subtitle: 'What to pack?',
          //       imagePath: 'assets/moving_in.png',
          //       onTap: () {},
          //     ),
          //
          //     const SizedBox(height: 24),
          //   ],
          // ),
        ),
      ),
    );
  }

  // REUSABLE CARD CONTAINER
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
                // Highlighted asset accent block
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
                        Icons.home_work_outlined,
                        color: Colors.white,
                      );
                    },
                  ),
                ),
                const SizedBox(width: 16),

                // Typography information column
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
