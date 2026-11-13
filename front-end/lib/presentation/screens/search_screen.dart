import 'package:flutter/material.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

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
          'Search',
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
              
              // INTERACTIVE TYPABLE SEARCH INPUT BAR
              TextField(
                controller: _searchController,
                autofocus: true, // Automatically opens keyboard when screen loads
                decoration: InputDecoration(
                  hintText: 'Search campus events, dorms, jobs...',
                  prefixIcon: const Icon(Icons.search, color: Color(0xFF747688), size: 22),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.clear, color: Color(0xFF747688), size: 20),
                    onPressed: () => _searchController.clear(),
                  ),
                  hintStyle: const TextStyle(color: Color(0xFF747688), fontFamily: 'Alata', fontSize: 14),
                  filled: true,
                  fillColor: const Color(0xFFF6F6F6),
                  contentPadding: const EdgeInsets.symmetric(vertical: 16),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
                onChanged: (query) {
                  // Code logic to filter lists goes here later
                },
              ),
              const SizedBox(height: 16),

              // Filter Quick Tags Row System
              const Text(
                'Popular Searches',
                style: TextStyle(
                  color: Color(0xFF110C26),
                  fontSize: 15,
                  fontFamily: 'Alata',
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                child: Row(
                  children: [
                    _buildFilterChip('Dorms'),
                    _buildFilterChip('Dining Hours'),
                    _buildFilterChip('Student Clubs'),
                    _buildFilterChip('Library'),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Scrollable Search Results Area Placeholder
              Expanded(
                child: ListView(
                  physics: const BouncingScrollPhysics(),
                  children: [
                    // Example matching card layout matching your app ecosystem
                    _buildResultCard(
                      title: 'Office of Student Activities (OSA)',
                      category: 'Student Life',
                      imagePath: 'assets/images/student_life_osa.png',
                    ),
                    _buildResultCard(
                      title: 'Welles Dining Hall Hours',
                      category: 'Living at K',
                      imagePath: 'assets/images/living_dining.png',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Quick selection pill helper
  Widget _buildFilterChip(String label) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label, style: const TextStyle(fontFamily: 'Alata', fontSize: 13, color: Color(0xFF110C26))),
        selected: false,
        backgroundColor: const Color(0xFFFFCD6B).withValues(alpha: 0.2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        onSelected: (bool selected) {},
      ),
    );
  }

  // Matching shadow layout cards
  Widget _buildResultCard({required String title, required String category, required String imagePath}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0F575C8A),
            blurRadius: 15,
            offset: Offset(0, 6),
          )
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(10),
        leading: Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: const Color(0xFFFFCD6B),
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(Icons.search_outlined, color: Colors.white),
        ),
        title: Text(
          title,
          style: const TextStyle(fontFamily: 'Alata', fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF110C26)),
        ),
        subtitle: Text(
          category,
          style: const TextStyle(fontFamily: 'Alata', fontSize: 12, color: Color(0xFF747688)),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 12, color: Color(0xFF747688)),
        onTap: () {},
      ),
    );
  }
}
