import 'package:flutter/material.dart';
import 'package:h1d023089_tugas7/sidemenu.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  Widget _buildAboutCard(IconData icon, String title, String description) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            description,
            style: TextStyle(
              color: Colors.grey[700],
              fontSize: 14,
              height: 1.5,
            ),
            textAlign: TextAlign.justify,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('About', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.info,
                      size: 50,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'About Me',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Get to know more about my journey',
                    style: TextStyle(
                      color: Colors.grey[400],
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            _buildAboutCard(
              Icons.person,
              'Biography',
              'Saya adalah seorang Mobile Developer enthusiast yang passionate dalam mengembangkan aplikasi mobile. Memiliki ketertarikan tinggi dalam mempelajari teknologi terbaru dan selalu berusaha untuk meningkatkan keterampilan dalam pengembangan aplikasi Flutter.',
            ),

            _buildAboutCard(
              Icons.work,
              'Professional Journey',
              'Sebagai Mobile Developer, saya fokus pada pengembangan aplikasi cross-platform menggunakan Flutter. Saya memiliki pengalaman dalam membangun aplikasi yang user-friendly, responsif, dan mengikuti best practices dalam pengembangan software.',
            ),

            _buildAboutCard(
              Icons.code,
              'Technical Skills',
              'Menguasai Flutter & Dart untuk pengembangan mobile aplikasi. Memahami konsep state management, API integration, local storage, dan berbagai package ecosystem Flutter. Selalu belajar dan mengikuti perkembangan teknologi mobile development.',
            ),

            _buildAboutCard(
              Icons.school,
              'Education',
              'Mahasiswa yang sedang menempuh pendidikan di bidang teknologi informasi. Aktif mengikuti mata kuliah pemrograman mobile dan terus mengasah kemampuan melalui praktikum dan project-project aplikasi.',
            ),

            _buildAboutCard(
              Icons.email,
              'Contact Information',
              'Saya dapat dihubungi melalui email di andhika.ilahi@mhs.unsoed.ac.id atau melalui nomor telepon +62 81931238181. Berlokasi di Purwokerto, Indonesia dan siap untuk berkolaborasi dalam project-project menarik.',
            ),

            _buildAboutCard(
              Icons.lightbulb,
              'Vision & Goals',
              'Visi saya adalah menjadi Mobile Developer yang profesional dan berkontribusi dalam menciptakan aplikasi yang bermanfaat bagi masyarakat. Terus belajar dan berkembang mengikuti perkembangan teknologi untuk menciptakan solusi digital yang inovatif.',
            ),

            const SizedBox(height: 24),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.favorite,
                    size: 32,
                    color: Colors.grey[300],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Thank You for Visiting!',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Feel free to reach out for any collaboration',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.grey[400],
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      drawer: const Sidemenu(),
    );
  }
}