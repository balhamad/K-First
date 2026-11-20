import 'package:flutter/material.dart';
import '../widgets/saved_page_button.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

typedef StudentLifeRows = List<Map<String, dynamic>>;

Future<StudentLifeRows> _loadRows() async {
  debugPrint('Loading Student Life Rows');

  final client = Supabase.instance.client;

  debugPrint('Active session: ${client.auth.currentSession != null}',);
  debugPrint('Current user loaded: ${client.auth.currentUser != null}',);

  final rows = await client.from('Student Life').select()
      .order('id', ascending:true).order('resource_name', ascending:true);

  debugPrint('Student Life row count: ${rows.length}');
  debugPrint('First row: ${rows.isEmpty ? 'none' : rows.first}');

  return rows;
}

class StudentLifeScreen extends StatelessWidget {
  StudentLifeScreen({super.key}) : _studentLifeFuture = _loadRows();

  final Future<StudentLifeRows> _studentLifeFuture;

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
          'Student Life',
          style: TextStyle(
            color: Color(0xFF110C26),
            fontFamily: 'Inria Serif',
            fontSize: 22,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
        actions: const [SavedPageButton(pageKey: 'student_life')],
      ),
      body: Center(
        child: Container(
          width: isWide ? 400 : screenSize.width,
          height: screenSize.height,
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: FutureBuilder<StudentLifeRows>(
            future: _studentLifeFuture,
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
          //
          //
              // // 1. OSA Card
              // _buildCategoryCard(
              //   title: 'OSA - Office of Student Activity',
              //   subtitle: 'Student Activities/Organization',
              //   imagePath: 'assets/osa.png',
              //   onTap: () {
              //     // Connect route action here later
              //   },
              // ),
              //
              // // 2. Student Events Card
              // _buildCategoryCard(
              //   title: 'Student Events',
              //   subtitle: 'Weekly/Special Programs',
              //   imagePath: 'assets/student_events.png',
              //   onTap: () {},
              // ),
              //
              // // 3. Fitness Card
              // _buildCategoryCard(
              //   title: 'Fitness',
              //   subtitle: 'Facilities on campus',
              //   imagePath: 'assets/fitness.png',
              //   onTap: () {},
              // ),
              //
              // // 4. Athletics Card
              // _buildCategoryCard(
              //   title: 'Athletics at K',
              //   subtitle: 'News and Teams',
              //   imagePath: 'assets/athletics.png',
              //   onTap: () {},
              // ),
              //
              // // 5. Diversity Card
              // _buildCategoryCard(
              //   title: 'Diversity at K',
              //   subtitle: 'Intercultural Student Life',
              //   imagePath: 'assets/diversity.png',
              //   onTap: () {},
              // ),
              //
              // // 6. Spiritual Life Card
              // _buildCategoryCard(
              //   title: 'Spiritual Life',
              //   subtitle: 'Chapel, Grow and Explore',
              //   imagePath: 'assets/spiritual_life.png',
              //   onTap: () {},
              // ),

          //     const SizedBox(height: 24),
          //   ],
          // ),
        ),
      ),
    );
  }

  // REUSABLE EMBEDDED COMPONENT: Generates perfectly layered custom cards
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
                // Stylized Accent Box holding the PNG image
                Container(
                  width: 84,
                  height: 84,
                  decoration: BoxDecoration(
                    color: const Color(
                      0xFFFFCD6B,
                    ), // Orange/yellow block background
                    borderRadius: BorderRadius.circular(12),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Image.asset(
                    imagePath,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      // Graceful fallback circle decoration if images aren't stored yet
                      return const Icon(Icons.image, color: Colors.white);
                    },
                  ),
                ),
                const SizedBox(width: 16),

                // Description Texts column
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
