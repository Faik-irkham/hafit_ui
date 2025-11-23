import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        textTheme: GoogleFonts.poppinsTextTheme(),
      ),
      home: const FitnessHomeScreen(),
    );
  }
}

class FitnessHomeScreen extends StatelessWidget {
  const FitnessHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Color bgTopColor = const Color(0xFF2F5D62);
    final Color bgBottomColor = const Color(0xFFDFE9E9);
    final Color accentOrange = const Color(0xFFFF8C00);
    final Color darkGreenText = const Color(0xFF0F3D3E);

    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                stops: const [0.0, 0.4, 1.0],
                colors: [
                  bgTopColor,
                  bgTopColor.withValues(alpha: 0.8),
                  bgBottomColor,
                ],
              ),
            ),
          ).animate().fadeIn(duration: 800.ms),
          SafeArea(
            bottom: false,
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 120),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children:
                    [
                          Row(
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.2),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(
                                  Icons.grid_4x4,
                                  color: Colors.white,
                                ),
                              ),
                              const Spacer(),
                              _buildHeaderIcon(Icons.watch_outlined),
                              const SizedBox(width: 12),
                              _buildHeaderIcon(Icons.notifications_none),
                              const SizedBox(width: 12),
                              const CircleAvatar(
                                radius: 22,
                                backgroundImage: NetworkImage(
                                  'https://i.pravatar.cc/150?img=12',
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 30),
                          RichText(
                            text: TextSpan(
                              style: GoogleFonts.poppins(
                                fontSize: 26,
                                color: const Color(0xFFE0F2F1),
                                height: 1.2,
                              ),
                              children: [
                                const TextSpan(text: 'Welcome, '),
                                TextSpan(
                                  text: 'Faik!',
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const TextSpan(text: ' here\'s your\n'),
                                TextSpan(
                                  text: 'health snapshot for today!',
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            "Today is 01 November 2025",
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.7),
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 25),
                          Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.25),
                                  borderRadius: BorderRadius.circular(30),
                                  border: Border.all(
                                    color: Colors.white.withValues(alpha: 0.1),
                                  ),
                                ),
                                child: TextField(
                                  style: const TextStyle(color: Colors.white),
                                  decoration: InputDecoration(
                                    hintText: 'Search...',
                                    hintStyle: TextStyle(
                                      color: Colors.white.withValues(
                                        alpha: 0.6,
                                      ),
                                    ),
                                    icon: Icon(
                                      Icons.search,
                                      color: darkGreenText,
                                    ),
                                    border: InputBorder.none,
                                  ),
                                ),
                              )
                              .animate()
                              .fadeIn(delay: 400.ms)
                              .shimmer(
                                duration: 1500.ms,
                                color: Colors.white54,
                              ),

                          const SizedBox(height: 30),
                          _buildSectionHeader("Today's stats"),
                          const SizedBox(height: 16),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            clipBehavior: Clip.none,
                            child: Row(
                              children: [
                                _buildStatCard(
                                  title: "Step to walk",
                                  value: "5,400",
                                  unit: "steps",
                                  tag: "Good",
                                  tagColor: darkGreenText,
                                  progress: 0.65,
                                  accentColor: accentOrange,
                                  icon: Icons.directions_walk,
                                  delay: 600,
                                ),
                                const SizedBox(width: 16),
                                _buildStatCard(
                                  title: "Cal burnt",
                                  value: "312",
                                  unit: "KCAL",
                                  tag: "Average",
                                  tagColor: darkGreenText.withValues(
                                    alpha: 0.8,
                                  ),
                                  progress: 0.45,
                                  accentColor: Colors.amber,
                                  icon: Icons.local_fire_department,
                                  delay: 800,
                                ),
                                const SizedBox(width: 16),
                                _buildStatCard(
                                  title: "Cal burnt",
                                  value: "312",
                                  unit: "KCAL",
                                  tag: "Average",
                                  tagColor: darkGreenText.withValues(
                                    alpha: 0.8,
                                  ),
                                  progress: 0.45,
                                  accentColor: Colors.amber,
                                  icon: Icons.local_fire_department,
                                  delay: 800,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 30),
                          _buildSectionHeader("Today's workout"),
                          const SizedBox(height: 16),
                          _buildWorkoutCard()
                              .animate()
                              .fadeIn(delay: 1000.ms, duration: 600.ms)
                              .slideY(
                                begin: 0.2,
                                end: 0,
                                curve: Curves.easeOutQuad,
                              ),
                        ]
                        .animate(interval: 100.ms)
                        .fadeIn(duration: 600.ms)
                        .slideX(begin: -0.1, end: 0, curve: Curves.easeOut),
              ),
            ),
          ),
          Positioned(
            left: 20,
            right: 20,
            bottom: 30,
            child:
                Container(
                      height: 75,
                      decoration: BoxDecoration(
                        color: const Color(0xFF032B2B),
                        borderRadius: BorderRadius.circular(40),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.3),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Row(
                              children: const [
                                Icon(
                                  Icons.home_filled,
                                  color: Color(0xFF032B2B),
                                ),
                                SizedBox(width: 8),
                                Text(
                                  "Home",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF032B2B),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          _buildBottomIcon(Icons.assignment_outlined),
                          _buildBottomIcon(Icons.bar_chart_rounded),
                          _buildBottomIcon(Icons.person_outline),
                        ],
                      ),
                    )
                    .animate()
                    .fadeIn(delay: 1200.ms)
                    .slideY(begin: 1, end: 0, curve: Curves.easeOutBack),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomIcon(IconData icon) {
    return IconButton(
      onPressed: () {},
      icon: Icon(icon, color: Colors.grey, size: 28),
    );
  }

  Widget _buildHeaderIcon(IconData icon) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
      ),
      child: Icon(icon, color: Colors.white, size: 20),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: const Color(0xFFE0F2F1),
          ),
        ),
        Text(
          "View more",
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.7),
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required String unit,
    required String tag,
    required Color tagColor,
    required double progress,
    required Color accentColor,
    required IconData icon,
    required int delay,
  }) {
    return Container(
          width: 160,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.85),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(color: Colors.grey[600], fontSize: 14),
              ),
              const SizedBox(height: 8),
              RichText(
                text: TextSpan(
                  style: GoogleFonts.poppins(color: Colors.black, height: 1.2),
                  children: [
                    TextSpan(
                      text: '$value\n',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextSpan(
                      text: unit,
                      style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: tagColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      tag,
                      style: const TextStyle(color: Colors.white, fontSize: 10),
                    ),
                  ),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 40,
                        height: 40,
                        child: CircularProgressIndicator(
                          value: progress,
                          backgroundColor: Colors.grey[300],
                          color: accentColor,
                          strokeWidth: 4,
                        ),
                      ).animate().scale(
                        delay: (delay + 300).ms,
                        duration: 400.ms,
                        curve: Curves.elasticOut,
                      ),
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: accentColor,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(icon, size: 14, color: Colors.white),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        )
        .animate()
        .fadeIn(delay: delay.ms)
        .slideX(begin: 0.2, end: 0, curve: Curves.easeOutQuad);
  }

  Widget _buildWorkoutCard() {
    return Container(
      width: double.infinity,
      height: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        image: const DecorationImage(
          image: AssetImage("assets/fit.png"),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
              const Color(0xFFBCCDCB).withValues(alpha: 0.9),
              Colors.transparent,
            ],
          ),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Upper body\nstrength",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0F3D3E),
                height: 1.1,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "16 exercises",
              style: TextStyle(fontSize: 14, color: Color(0xFF0F3D3E)),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                _buildMiniChip(Icons.timer, "350 Cal"),
                const SizedBox(width: 12),
                _buildMiniChip(
                  Icons.local_fire_department,
                  "350 Cal",
                  isOrange: true,
                ),
                const Spacer(),
                CircleAvatar(
                      backgroundColor: Colors.white,
                      radius: 20,
                      child: const Icon(Icons.play_arrow, color: Colors.black),
                    )
                    .animate(onPlay: (controller) => controller.repeat())
                    .shimmer(duration: 2000.ms, delay: 1000.ms),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMiniChip(IconData icon, String label, {bool isOrange = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(icon, size: 14, color: isOrange ? Colors.orange : Colors.black),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
