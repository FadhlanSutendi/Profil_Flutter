import 'package:flutter/material.dart';

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    const double cardRadius = 28;

    return Scaffold(
      backgroundColor: const Color(0xFFF1F2F4),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header: avatar + nama (2 baris)
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ClipOval(
                  child: Image.asset(
                    "assets/foto1.png",
                    width: 100, // diameter = radius * 2
                    height: 100,
                    fit: BoxFit.cover, // gambar dipaksa penuh
                  ),
                ),
                const SizedBox(width: 16),
                const Expanded(
                  child: Text(
                    'Muhammad Fadhlan\nFarizan Sutendi',
                    style: TextStyle(
                      fontSize: 20,
                      height: 1.25,
                      fontWeight: FontWeight.w700,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),

            // ABOUT
            _BlueCard(
              radius: cardRadius,
              title: 'About Me',
              child: const Text(
                "Hello, My name Muhammad Fadhlan Farizan Sutendi,\n"
                "I'm 17 years old, I was born in Bogor, I have 2 older brother.\n"
                "I'm from South Bogor; I live in Spn Lido.\n"
                "My hobby is thrifting and playing football.\n"
                "Now I'm studying in Wikrama Vocational High School.",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 13.8,
                  height: 1.5,
                ),
              ),
            ),
            const SizedBox(height: 14),

            // HISTORY
            _BlueCard(
              radius: cardRadius,
              title: 'History',
              child: const Text(
                "During my studies, I discovered my passion in various fields. "
                "I participated in various activities that helped me learn teamwork. "
                "Currently, I'm pursuing my dream of becoming a mobile developer, "
                "with dreams of pursuing my dreams.",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 13.8,
                  height: 1.5,
                ),
              ),
            ),
            const SizedBox(height: 14),

            // SKILLS
            _BlueCard(
              radius: cardRadius,
              title: 'Skills',
              centerTitle: true,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: const [
                      _SkillIcon(
                        // Flutter logo tersedia widget bawaannya
                        child: FlutterLogo(size: 42),
                        percent: '65%',
                      ),
                      _SkillIcon(
                        // Coba pakai assets/html.png; kalau tidak ada, fallback ke teks "HTML"
                        asset: 'assets/image 2.png',
                        fallbackText: 'HTML',
                        percent: '75%',
                      ),
                      _SkillIcon(
                        // Coba pakai assets/css.png; kalau tidak ada, fallback ke teks "CSS"
                        asset: 'assets/image 3.png',
                        fallbackText: 'CSS',
                        percent: '80%',
                      ),
                    ],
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

/// BLUE GRADIENT CARD with shadow + title
class _BlueCard extends StatelessWidget {
  final double radius;
  final String title;
  final Widget child;
  final bool centerTitle;

  const _BlueCard({
    required this.radius,
    required this.title,
    required this.child,
    this.centerTitle = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF2447A7), // dark blue
            Color(0xFF3E73E0), // mid
            Color(0xFF5AA6FF), // light blue
          ],
        ),
        borderRadius: BorderRadius.circular(radius),
        boxShadow: const [
          BoxShadow(
            color: Color(0x33000000), // black26 (hex with alpha)
            blurRadius: 22,
            spreadRadius: 0,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment:
            centerTitle ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        children: [
          Text(
            title,
            textAlign: centerTitle ? TextAlign.center : TextAlign.start,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              height: 1.0,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

/// Single skill icon box with white tile + shadow + percent text
class _SkillIcon extends StatelessWidget {
  final String? asset;
  final String? fallbackText; // shown if asset missing
  final Widget? child; // e.g., FlutterLogo
  final String percent;

  const _SkillIcon({
    this.asset,
    this.fallbackText,
    this.child,
    required this.percent,
  });

  @override
  Widget build(BuildContext context) {
    Widget inner = child ??
        (asset != null
            ? Image.asset(
                asset!,
                width: 42,
                height: 42,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => Text(
                  fallbackText ?? '',
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
              )
            : const SizedBox());

    return Column(
      children: [
        Container(
          width: 84,
          height: 84,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
            boxShadow: const [
              BoxShadow(
                color: Color(0x22000000),
                blurRadius: 14,
                offset: Offset(0, 6),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: inner,
        ),
        const SizedBox(height: 8),
        Text(
          percent,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
