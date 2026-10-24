import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeWelcomeScreen extends StatelessWidget {
  const HomeWelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: 402,
              height: 874,
              clipBehavior: Clip.antiAlias,
              decoration: const BoxDecoration(color: Colors.white),
              child: Stack(
                children: [
                  // Decorative Backdrop Graphic Asset
                  Positioned(
                    left: -45,
                    top: 200,
                    child: Transform.scale(
                      scaleX: 1.5, // Keeps horizontal normal
                      scaleY: -1.0, // Flips/mirrors vertically (-1.0)
                      child: Container(
                        transform: Matrix4.identity()..rotateZ(-1.1),
                        width: 153.04,
                        height: 222.06,
                        child: Image.asset(
                          'assets/top_home_bee_trail.png',
                          fit: BoxFit.fill,
                          errorBuilder: (context, error, stackTrace) =>
                              const SizedBox(),
                        ),
                      ),
                    ),
                  ),

                  // Decorative Backdrop Graphic Asset
                  Positioned(
                    left: 75,
                    top: 0,
                    child: Transform.scale(
                      scaleX: 1.6, // Keeps horizontal normal
                      scaleY: -1.0, // Flips/mirrors vertically (-1.0)
                      child: Container(
                        transform: Matrix4.identity()..rotateZ(-1.0),
                        width: 153.04,
                        height: 222.06,
                        child: Image.asset(
                          'assets/top_home_bee_trail.png',
                          fit: BoxFit.fill,
                          errorBuilder: (context, error, stackTrace) =>
                              const SizedBox(),
                        ),
                      ),
                    ),
                  ),

                  // Header Greeting Component: "Welcome to Discover K"
                  Positioned(
                    left: 29,
                    top: 53,
                    child: SizedBox(
                      width: 338,
                      height: 92,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Welcome,\nto Discover K ',
                            style: GoogleFonts.inriaSerif(
                              color: Colors.black,
                              fontSize: 36,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 6.0),
                            child: Image.asset(
                              'assets/buzz_hornet.png',
                              width: 60,
                              height: 70,
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) =>
                                  const SizedBox(),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // ================= CATEGORY BUTTON CARDS =================

                  // CARD 1: Student Life (Icon on Left)
                  Positioned(
                    left: 23,
                    top: 187,
                    child: InkWell(
                      onTap: () =>
                          Navigator.pushNamed(context, '/student_life'),
                      borderRadius: BorderRadius.circular(21),
                      child: Container(
                        width: 344,
                        height: 102,
                        decoration: ShapeDecoration(
                          color: const Color(0xFFEDBE6C),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20.96),
                          ),
                          shadows: const [
                            BoxShadow(
                              color: Color(0x1E2E2E4E),
                              blurRadius: 20,
                              offset: Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Stack(
                          children: [
                            // Icon on Left
                            Positioned(
                              left: 24,
                              top: 10,
                              child: Image.asset(
                                'assets/student_life.png',
                                width: 82,
                                height: 82,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    const Icon(
                                      Icons.emoji_people,
                                      color: Colors.white,
                                      size: 40,
                                    ),
                              ),
                            ),
                            // Text on Right
                            Positioned(
                              left: 125,
                              top: 36,
                              child: Text(
                                'Student Life',
                                style: GoogleFonts.inriaSans(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // CARD 2: Living at K (Icon on Left)
                  Positioned(
                    left: 23,
                    top: 310,
                    child: InkWell(
                      onTap: () => Navigator.pushNamed(context, '/living_at_k'),
                      borderRadius: BorderRadius.circular(21),
                      child: Container(
                        width: 344,
                        height: 102,
                        decoration: ShapeDecoration(
                          color: const Color(0xFFF59762),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20.96),
                          ),
                          shadows: const [
                            BoxShadow(
                              color: Color(0x1E2E2E4E),
                              blurRadius: 20,
                              offset: Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Stack(
                          children: [
                            Positioned(
                              left: 24,
                              top: 15,
                              child: Image.asset(
                                'assets/house.png',
                                width: 78,
                                height: 71,
                                fit: BoxFit.fill,
                                errorBuilder: (context, error, stackTrace) =>
                                    const Icon(
                                      Icons.home_work,
                                      color: Colors.white,
                                      size: 40,
                                    ),
                              ),
                            ),
                            Positioned(
                              left: 125,
                              top: 36,
                              child: Text(
                                'Living at K',
                                style: GoogleFonts.inriaSans(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // CARD 3: Get Involved (Icon on Left)
                  Positioned(
                    left: 23,
                    top: 433,
                    child: InkWell(
                      onTap: () =>
                          Navigator.pushNamed(context, '/get_involved'),
                      borderRadius: BorderRadius.circular(21),
                      child: Container(
                        width: 344,
                        height: 102,
                        decoration: ShapeDecoration(
                          color: const Color(0xFFEDBE6C),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20.96),
                          ),
                          shadows: const [
                            BoxShadow(
                              color: Color(0x1E2E2E4E),
                              blurRadius: 20,
                              offset: Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Stack(
                          children: [
                            Positioned(
                              left: 24,
                              top: 16,
                              child: Image.asset(
                                'assets/get_involved.png',
                                width: 70,
                                height: 70,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    const Icon(
                                      Icons.groups,
                                      color: Colors.white,
                                      size: 40,
                                    ),
                              ),
                            ),
                            Positioned(
                              left: 125,
                              top: 36,
                              child: Text(
                                'Get Involved',
                                style: GoogleFonts.inriaSans(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // CARD 4: Academics (Icon on Left)
                  Positioned(
                    left: 23,
                    top: 556,
                    child: InkWell(
                      onTap: () => Navigator.pushNamed(context, '/academics'),
                      borderRadius: BorderRadius.circular(21),
                      child: Container(
                        width: 344,
                        height: 102,
                        decoration: ShapeDecoration(
                          color: const Color(0xFFF59762),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20.96),
                          ),
                          shadows: const [
                            BoxShadow(
                              color: Color(0x1E2E2E4E),
                              blurRadius: 20,
                              offset: Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Stack(
                          children: [
                            Positioned(
                              left: 24,
                              top: 9,
                              child: Image.asset(
                                'assets/academics.png',
                                width: 74,
                                height: 84,
                                fit: BoxFit.fill,
                                errorBuilder: (context, error, stackTrace) =>
                                    const Icon(
                                      Icons.school,
                                      color: Colors.white,
                                      size: 40,
                                    ),
                              ),
                            ),
                            Positioned(
                              left: 125,
                              top: 36,
                              child: Text(
                                'Academics',
                                style: GoogleFonts.inriaSans(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // FLOATING QUESTION MARK BUTTON (?)
                  Positioned(
                    left: 176,
                    top: 678,
                    child: Container(
                      width: 50,
                      height: 50,
                      decoration: const BoxDecoration(
                        color: Color(0xFFFFA726),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Color(0x1E2E2E4E),
                            blurRadius: 10,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Center(
                        child: Text(
                          '?',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      // ================= BOTTOM MENU ITEM BAR SYSTEM =================
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFFF08C18),
        unselectedItemColor: const Color(0xFF2C3550),
        showSelectedLabels: true,
        showUnselectedLabels: true,
        selectedLabelStyle: GoogleFonts.alata(fontSize: 12),
        unselectedLabelStyle: GoogleFonts.alata(fontSize: 12),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: 'Explore'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark_border_rounded),
            label: 'Saved',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline_rounded),
            label: 'Profile',
          ),
        ],
        onTap: (index) {
          switch (index) {
            case 0:
              break;
            case 1:
              Navigator.pushNamed(context, '/search');
              break;
            case 2:
              Navigator.pushNamed(context, '/saved');
              break;
            case 3:
              Navigator.pushNamed(context, '/profile');
              break;
          }
        },
      ),
    );
  }
}
