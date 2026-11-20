import 'package:flutter/material.dart';
import '../widgets/saved_page_button.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

typedef GetInvolvedRows = List<Map<String, dynamic>>;

Future<GetInvolvedRows> _loadRows() async {
  debugPrint('Loading Get Involved Rows');

  final client = Supabase.instance.client;

  debugPrint('Active session: ${client.auth.currentSession != null}',);
  debugPrint('Current user loaded: ${client.auth.currentUser != null}',);

  final rows = await client.from('Get Involved').select()
      .order('id', ascending:true).order('resource_name', ascending:true);

  debugPrint('Get Involved row count: ${rows.length}');
  debugPrint('First row: ${rows.isEmpty ? 'none' : rows.first}');

  return rows;
}

class GetInvolvedScreen extends StatelessWidget {
  GetInvolvedScreen({super.key}) : _getInvolvedFuture = _loadRows();

  final Future<GetInvolvedRows> _getInvolvedFuture;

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
          'Get Involved',
          style: TextStyle(
            color: Color(0xFF110C26),
            fontFamily: 'Inria Serif',
            fontSize: 22,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
        actions: const [SavedPageButton(pageKey: 'get_involved')],
      ),
      body: Center(
        child: Container(
          width: isWide ? 400 : screenSize.width,
          height: screenSize.height,
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: FutureBuilder<GetInvolvedRows>(
            future: _getInvolvedFuture,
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
          //     // 1. Handshake/Student Jobs
          //     _buildCategoryCard(
          //       title: 'Handshake/Student Jobs',
          //       subtitle: 'On and off-campus roles',
          //       imagePath: 'assets/handshake.png',
          //       onTap: () {},
          //     ),
          //
          //     // 2. Financial Aid
          //     _buildCategoryCard(
          //       title: 'Financial Aid',
          //       subtitle: 'Room 111 Mandelle Hall',
          //       imagePath: 'assets/financial_aid.png',
          //       onTap: () {},
          //     ),
          //
          //     // 3. Hornet HQ
          //     _buildCategoryCard(
          //       title: 'Hornet HQ',
          //       subtitle: 'Academic planning & portal',
          //       imagePath: 'assets/hornet_hq.png',
          //       onTap: () {},
          //     ),
          //
          //     // 4. CCPD
          //     _buildCategoryCard(
          //       title: 'CCPD - Center for Career and Professional Development',
          //       subtitle: 'Room 102 Dewing Hall',
          //       imagePath: 'assets/ccpd.png',
          //       onTap: () {},
          //     ),
          //
          //     // 5. CCE
          //     _buildCategoryCard(
          //       title: 'CCE - Center for Civic Engagement',
          //       subtitle: 'Room 004 Dewing Hall',
          //       imagePath: 'assets/cce.png',
          //       onTap: () {},
          //     ),
          //
          //     // 6. Social Justice
          //     _buildCategoryCard(
          //       title: 'Social Justice',
          //       subtitle: 'Arcus Center',
          //       imagePath: 'assets/social_justice.png',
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
                // Highlighted visual container block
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
                        Icons.groups_outlined,
                        color: Colors.white,
                      );
                    },
                  ),
                ),
                const SizedBox(width: 16),

                // Content description texts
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
