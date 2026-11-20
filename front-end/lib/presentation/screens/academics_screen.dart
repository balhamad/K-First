import 'package:flutter/material.dart';
import '../widgets/saved_page_button.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

typedef AcademicRows = List<Map<String, dynamic>>;

Future<AcademicRows> _loadRows() async {
  debugPrint('Loading Academic Rows');

  final client = Supabase.instance.client;

  debugPrint('Active session: ${client.auth.currentSession != null}',);
  debugPrint('Current user loaded: ${client.auth.currentUser != null}',);

  final rows = await client.from('Academics').select()
      .order('id', ascending:true).order('resource_name', ascending:true);

  debugPrint('Academics row count: ${rows.length}');
  debugPrint('First row: ${rows.isEmpty ? 'none' : rows.first}');

  return rows;
}


class AcademicsScreen extends StatelessWidget {
  AcademicsScreen({super.key}) : _academicFuture = _loadRows();

  final Future<AcademicRows> _academicFuture;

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
          child: FutureBuilder<AcademicRows>(
            future: _academicFuture,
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

              /*
              PLAN:
              There seems to be a constructor for building cards (_buildCategoryCard)
              so I should just need to feed that data that I get from Supabase queries.
              The code for the card builder is below.

              First I'll query Supabase's tables and store them in an array or file
              then render each one until the array/file is empty or has ended.

              Each card seems to have an "onTap" function that is empty, so I
              should be able to just implement the detailed page version by creating
              a template screen that is then filled with the info from Supabase.
              * */

              // // 0. Test Card
              // _buildCategoryCard(
              //   title: 'Test Card',
              //   subtitle: 'This is a Test Card',
              //   imagePath: '',
              //   onTap: () =>
              //       Navigator.pushNamed(context, '/resource'),
              // ),
              //
              // // 1. Departments Card
              // _buildCategoryCard(
              //   title: 'Departments',
              //   subtitle: 'Academic Buildings',
              //   imagePath: 'assets/departments.png',
              //   onTap: () {},
              // ),
              //
              // // 2. Calendar Card
              // _buildCategoryCard(
              //   title: 'Calendar',
              //   subtitle: 'Academic Calendar',
              //   imagePath: 'assets/calendar.png',
              //   onTap: () {},
              // ),
              //
              // // 3. The Faculty Card
              // _buildCategoryCard(
              //   title: 'The Faculty',
              //   subtitle: 'Office/Contacts',
              //   imagePath: 'assets/faculty.png',
              //   onTap: () {},
              // ),
              //
              // // 4. Student Forms Card
              // _buildCategoryCard(
              //   title: 'Student Forms',
              //   subtitle: 'Mandelle Hall',
              //   imagePath: 'assets/forms.png',
              //   onTap: () {},
              // ),
              //
              // // 5. Library Card
              // _buildCategoryCard(
              //   title: 'Library',
              //   subtitle: '150 Thompson St',
              //   imagePath: 'assets/library.png',
              //   onTap: () {},
              // ),
              //
              // // 6. Graduation Requirements Card
              // _buildCategoryCard(
              //   title: 'Graduation Requirements',
              //   subtitle: 'Department Heads',
              //   imagePath: 'assets/graduation_requirements.png',
              //   onTap: () {},
              // ),

          //     const SizedBox(height: 24),
          //   ],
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
