// ignore_for_file: avoid_web_libraries_in_flutter
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatefulWidget {
  const PortfolioApp({super.key});

  @override
  State<PortfolioApp> createState() => _PortfolioAppState();
}

class _PortfolioAppState extends State<PortfolioApp> {
  bool isDarkMode = false; // 🔹 Light mode by default

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Johnny’s Portfolio˙⋆✮",
      debugShowCheckedModeBanner: false,
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      darkTheme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0A0C10),
        textTheme: GoogleFonts.poppinsTextTheme(),
        colorScheme: const ColorScheme.dark(
          primary: Colors.cyanAccent,
          background: Color(0xFF0A0C10),
          surface: Color(0xFF12151C),
        ),
      ),
      theme: ThemeData.light().copyWith(
        scaffoldBackgroundColor: Colors.grey[100],
        textTheme: GoogleFonts.poppinsTextTheme(),
        colorScheme: const ColorScheme.light(
          primary: Colors.cyan,
          background: Colors.white,
          surface: Color(0xFFF3F3F3),
        ),
      ),
      home: Scaffold(
        backgroundColor:
            isDarkMode ? const Color(0xFF0A0C10) : Colors.grey[100],
        appBar: AppBar(
          backgroundColor:
              isDarkMode ? const Color(0xFF0A0C10) : Colors.grey[100],
          elevation: 0,
          title: Text(
            "Johnny’s Tech Portfolio ⚙️",
            style: GoogleFonts.orbitron(
              color: isDarkMode ? Colors.cyanAccent : Colors.cyan[800],
              fontWeight: FontWeight.w700,
              letterSpacing: 1.2,
              fontSize: 20,
            ),
          ),
          actions: [
            IconButton(
              icon: Icon(
                isDarkMode ? Icons.light_mode : Icons.dark_mode,
                color: isDarkMode ? Colors.cyanAccent : Colors.black,
              ),
              onPressed: () => setState(() => isDarkMode = !isDarkMode),
            ),
            const SizedBox(width: 12),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              AnimatedOpacity(
                  duration: const Duration(milliseconds: 600),
                  opacity: 1,
                  child: ProfileSection(isDarkMode: isDarkMode)),
              const SizedBox(height: 40),
              AnimatedOpacity(
                  duration: const Duration(milliseconds: 800),
                  opacity: 1,
                  child: ProjectsSection(isDarkMode: isDarkMode)),
              const SizedBox(height: 40),
              AnimatedOpacity(
                  duration: const Duration(milliseconds: 900),
                  opacity: 1,
                  child: const SkillsSection()),
              const SizedBox(height: 50),
              FooterSection(isDarkMode: isDarkMode),
            ],
          ),
        ),
      ),
    );
  }
}

// 🔹 PROFILE SECTION
class ProfileSection extends StatelessWidget {
  final bool isDarkMode;
  const ProfileSection({super.key, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isWide = screenWidth > 700;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: isWide ? 40 : 10),
      child: Column(
        children: [
          // 🔹 Neon border around profile pic
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const SweepGradient(
                colors: [
                  Colors.cyanAccent,
                  Colors.blueAccent,
                  Colors.purpleAccent,
                  Colors.pinkAccent,
                  Colors.orangeAccent,
                  Colors.yellowAccent,
                  Colors.greenAccent,
                  Colors.cyanAccent,
                ],
                stops: [0.0, 0.16, 0.32, 0.48, 0.64, 0.80, 0.96, 1.0],
                startAngle: 0.0,
                endAngle: 6.283,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.cyanAccent.withValues(alpha: 0.3),
                  blurRadius: 15,
                  spreadRadius: 2,
                )
              ],
            ),
            child: const CircleAvatar(
              radius: 90,
              backgroundImage: AssetImage('lib/assets/jani.jpg'),
            ),
          ),
          const SizedBox(height: 20),
          Text("Johnny Cañasarez",
              style: GoogleFonts.orbitron(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: isDarkMode ? Colors.cyanAccent : Colors.cyan[700],
              )),
          Text("BS Information Technology | 3rd Year",
              style: GoogleFonts.poppins(
                fontSize: 15,
                color: isDarkMode ? Colors.grey[400] : Colors.grey[800],
              )),
          const SizedBox(height: 12),
          Text(
            "Aspiring Developer 💻 | IT Student",
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              color: isDarkMode ? Colors.grey[400] : Colors.grey[700],
            ),
          ),

          // 🔹 Added personal description here
          const SizedBox(height: 10),
          Text(
            "A passionate and creative IT student who loves building digital experiences. "
            "Driven by curiosity, I aim to blend design and functionality to craft modern, efficient, "
            "and user-friendly applications.",
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 14,
              height: 1.5,
              color: isDarkMode ? Colors.grey[400] : Colors.grey[700],
            ),
          ),

          const SizedBox(height: 18),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 18,
            children: [
              _socialIcon(FontAwesomeIcons.facebook,
                  "https://www.facebook.com/share/1EY9f21Rc4/", isDarkMode),
              _socialIcon(FontAwesomeIcons.instagram,
                  "https://www.instagram.com/zannybii?igsh=YWx5YzIyMzN2bXJ3", isDarkMode),
              _socialIcon(FontAwesomeIcons.github, "https://github.com/ZannyBi",
                  isDarkMode),
              _socialIcon(Icons.email_outlined, "mailto:jhonnycanasares@gmail.com",
                  isDarkMode),
            ],
          ),
        ],
      ),
    );
  }

  Widget _socialIcon(IconData icon, String url, bool isDarkMode) {
    return InkWell(
      onTap: () => launchUrl(Uri.parse(url)),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isDarkMode
              ? Colors.cyanAccent.withValues(alpha: 0.1)
              : Colors.cyan.withValues(alpha: 0.1),
          boxShadow: [
            BoxShadow(
              color: Colors.cyanAccent.withValues(alpha: 0.2),
              blurRadius: 8,
              spreadRadius: 1,
            )
          ],
        ),
        child: Icon(icon,
            size: 20, color: isDarkMode ? Colors.cyanAccent : Colors.cyan[700]),
      ),
    );
  }
}

// 🔹 PROJECTS SECTION
class ProjectsSection extends StatelessWidget {
  final bool isDarkMode;
  const ProjectsSection({super.key, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("Projects 💼",
            style: GoogleFonts.orbitron(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: isDarkMode ? Colors.cyanAccent : Colors.cyan[700],
            )),
        const SizedBox(height: 20),
        LayoutBuilder(builder: (context, constraints) {
          final isWide = constraints.maxWidth > 600;
          return GridView.count(
            shrinkWrap: true,
            crossAxisCount: isWide ? 3 : 1,
            mainAxisSpacing: 15,
            crossAxisSpacing: 15,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              projectCard(
                "Portfolio Website",
                "A responsive Flutter-based portfolio with animations.",
                "https://github.com/ZannyBi/Portfolio-App",
                true,
                context,
                'lib/assets/portfolio.png',
              ),
              projectCard(
                "Quiz App",
                "An interactive quiz app with score tracking and transitions.",
                "",
                false,
                context,
                'lib/assets/quiz.png',
              ),
              projectCard(
                "Blog Platform",
                "A blog system built with React & Firebase backend.",
                "",
                false,
                context,
                'lib/assets/blog.png',
              ),
            ],
          );
        }),
      ],
    );
  }

  Widget projectCard(String title, String desc, String link, bool hasLink,
      BuildContext context, String imagePath) {
    final theme = Theme.of(context);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        gradient: LinearGradient(
          colors: [
            theme.colorScheme.surface.withValues(alpha: 0.9),
            theme.colorScheme.surface.withValues(alpha: 0.6)
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(
          color: Colors.cyanAccent.withValues(alpha: 0.5),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.cyanAccent.withValues(alpha: 0.2),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(15)),
            child: Image.asset(
              imagePath,
              height: 120,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: GoogleFonts.orbitron(
                      fontSize: 15,
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    )),
                const SizedBox(height: 8),
                Text(desc,
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.8),
                    )),
                const SizedBox(height: 10),
                Align(
                  alignment: Alignment.bottomRight,
                  child: hasLink
                      ? GestureDetector(
                          onTap: () => launchUrl(Uri.parse(link)),
                          child: Text("View ↗",
                              style: GoogleFonts.poppins(
                                color: Colors.cyanAccent,
                                fontWeight: FontWeight.w500,
                                fontSize: 13,
                              )),
                        )
                      : Text("Coming soon 🚧",
                          style: GoogleFonts.poppins(
                              color: Colors.grey.shade500, fontSize: 12)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// 🔹 SKILLS SECTION
class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("Skills ⚙️",
            style: GoogleFonts.orbitron(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.primary,
            )),
        const SizedBox(height: 20),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          alignment: WrapAlignment.center,
          children: [
            skillChip("Flutter"),
            skillChip("Dart"),
            skillChip("React"),
            skillChip("JavaScript"),
            skillChip("Firebase"),
            skillChip("UI/UX Design"),
            skillChip("Git & GitHub"),
            skillChip("Problem Solving"),
          ],
        ),
      ],
    );
  }

  Widget skillChip(String label) {
    return Chip(
      backgroundColor: Colors.cyanAccent.withValues(alpha: 0.15),
      label: Text(label,
          style: GoogleFonts.poppins(
              color: Colors.cyanAccent, fontWeight: FontWeight.w500)),
    );
  }
}

// 🔹 FOOTER SECTION
class FooterSection extends StatelessWidget {
  final bool isDarkMode;
  const FooterSection({super.key, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Divider(thickness: 0.6),
        const SizedBox(height: 8),
        Text(
          "© 2025 Johnny’s Tech Portfolio | Built with Flutter 💙",
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(
              fontSize: 12,
              color: isDarkMode ? Colors.grey[400] : Colors.grey[700]),
        ),
      ],
    );
  }
}
