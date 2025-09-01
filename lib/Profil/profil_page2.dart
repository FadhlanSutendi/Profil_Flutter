import 'package:flutter/material.dart';
import 'profil_page.dart'; // pastikan file profil_page.dart ada

class ProfilPage2 extends StatelessWidget {
  const ProfilPage2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Center(
        child: Container(
          width: 320,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 15,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // bagian atas background biru + foto
              Container(
                height: 140,
                decoration: const BoxDecoration(
                  color: Color.fromARGB(255, 5, 44, 83), // biru flat
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                  ),
                ),
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: ClipOval(
                    child: Image.asset(
                      "assets/foto1.png",
                      width: 100, // diameter = radius * 2
                      height: 100,
                      fit: BoxFit.cover, // gambar dipaksa penuh
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // title & subtitle
              const Text(
                "Fadhlan F Sutendi",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                "Mobile Developer",
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 18),

              // social media icons

              const SizedBox(height: 20),

              // button
              Padding(
                padding: const EdgeInsets.only(bottom: 22),
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ProfilPage(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color.fromARGB(255, 5, 44, 83),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 50,
                      vertical: 14,
                    ),
                    elevation: 2,
                  ),
                  child: const Text(
                    "Profile",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
