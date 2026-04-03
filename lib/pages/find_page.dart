import 'package:comfomed/pages/shifoxonalar_page.dart';
import 'package:flutter/material.dart';

// ─── Models ────────────────────────────────────────────────────────────────
class Category {
  final String label;
  final IconData icon;

  const Category({required this.label, required this.icon});
}

class Doctor {
  final String name;
  final String specialty;
  final double rating;
  final String distance;
  final String imageUrl;

  const Doctor({
    required this.name,
    required this.specialty,
    required this.rating,
    required this.distance,
    required this.imageUrl,
  });
}

// ─── Sample Data ───────────────────────────────────────────────────────────
final List<Category> categories = [
  Category(label: 'General', icon: Icons.monitor_heart_outlined),
  Category(label: 'Lungs Specialist', icon: Icons.air_outlined),
  Category(label: 'Dentist', icon: Icons.mood_outlined),
  Category(label: 'Psychiatrist', icon: Icons.psychology_outlined),
  Category(label: 'Covid-19', icon: Icons.coronavirus_outlined),
  Category(label: 'Surgeon', icon: Icons.medical_services_outlined),
  Category(label: 'Cardiologist', icon: Icons.favorite_border_outlined),
];

final Doctor recommendedDoctor = Doctor(
  name: 'Dr. Marcus Horizon',
  specialty: 'Chardiologist',
  rating: 4.7,
  distance: '800m away',
  imageUrl: 'https://randomuser.me/api/portraits/men/32.jpg',
);

final List<Doctor> recentDoctors = [
  Doctor(
    name: 'Dr. Marcus',
    specialty: 'Cardiologist',
    rating: 4.7,
    distance: '800m',
    imageUrl: 'https://randomuser.me/api/portraits/men/32.jpg',
  ),
  Doctor(
    name: 'Dr. Maria',
    specialty: 'Psychologist',
    rating: 4.8,
    distance: '1.5km',
    imageUrl: 'https://randomuser.me/api/portraits/women/44.jpg',
  ),
  Doctor(
    name: 'Dr. Stevi',
    specialty: 'Orthopedist',
    rating: 4.6,
    distance: '2km',
    imageUrl: 'https://randomuser.me/api/portraits/women/68.jpg',
  ),
  Doctor(
    name: 'Dr. Luke',
    specialty: 'Surgeon',
    rating: 4.9,
    distance: '3km',
    imageUrl: 'https://randomuser.me/api/portraits/men/75.jpg',
  ),
];

// ─── Find Doctors Page ─────────────────────────────────────────────────────
class FindDoctorsPage extends StatefulWidget {
  const FindDoctorsPage({super.key});

  @override
  State<FindDoctorsPage> createState() => _FindDoctorsPageState();
}

class _FindDoctorsPageState extends State<FindDoctorsPage> {
  int _selectedCategory = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSearchBar(),
            const SizedBox(height: 24),
            _buildSectionTitle('Kategoriya'),
            const SizedBox(height: 16),
            _buildCategories(),
            const SizedBox(height: 24),
            _buildSectionTitle('Tavsiya etilgan shifokorlar'),
            const SizedBox(height: 14),
            _buildRecommendedCard(),
            const SizedBox(height: 24),
            _buildSectionTitle('Sizning so‘nggi shifokorlaringiz'),
            const SizedBox(height: 14),
            _buildRecentDoctors(),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  // ── AppBar ─────────────────────────────────────────────────────────────
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(
          Icons.arrow_back_ios_new_rounded,
          color: Color(0xFF1A1A1A),
          size: 20,
        ),
        onPressed: () => Navigator.of(context).maybePop(),
      ),
      title: const Text(
        'Find Doctors',
        style: TextStyle(
          color: Color(0xFF1A1A1A),
          fontSize: 17,
          fontWeight: FontWeight.w600,
        ),
      ),
      centerTitle: true,
    );
  }

  // ── Search Bar ─────────────────────────────────────────────────────────
  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: const Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(50),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: TextField(
          decoration: const InputDecoration(
            icon: Icon(Icons.search, color: Color(0xFFAAAAAA), size: 20),
            hintText: 'Shifokorlani qidirish...',
            hintStyle: TextStyle(
              color: Color(0xFFAAAAAA),
              fontSize: 14,
            ),
            border: InputBorder.none,
          ),
        ),
      ),
    );
  }

  // ── Section Title ──────────────────────────────────────────────────────
  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        color: Color(0xFF1A1A1A),
      ),
    );
  }

  // ── Categories Grid ────────────────────────────────────────────────────
  Widget _buildCategories() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 16,
        crossAxisSpacing: 12,
        childAspectRatio: 0.8,
      ),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        final cat = categories[index];
        final isSelected = _selectedCategory == index;
        return GestureDetector(
          onTap: () => setState(() => _selectedCategory = index),
          child: Column(
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  color: isSelected
                      ? const Color(0xFF1D9E75)
                      : const Color(0xFFE1F5EE),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  cat.icon,
                  size: 24,
                  color: isSelected
                      ? Colors.white
                      : const Color(0xFF1D9E75),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                cat.label,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 10,
                  color: isSelected
                      ? const Color(0xFF1D9E75)
                      : const Color(0xFF888888),
                  fontWeight: isSelected
                      ? FontWeight.w600
                      : FontWeight.w400,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ── Recommended Doctor Card ────────────────────────────────────────────
  Widget _buildRecommendedCard() {
    final doc = recommendedDoctor;
    return GestureDetector(
      onTap: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>DoctorDetailPage()));
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 14,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            // Image
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                bottomLeft: Radius.circular(16),
              ),
              child: Image.network(
                doc.imageUrl,
                width: 110,
                height: 110,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => _avatarPlaceholder(110),
              ),
            ),

            // Info
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      doc.name,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1A1A1A),
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      doc.specialty,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFFAAAAAA),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const Icon(Icons.star_rounded,
                            color: Color(0xFF1D9E75), size: 16),
                        const SizedBox(width: 4),
                        Text(
                          doc.rating.toStringAsFixed(1),
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF1D9E75),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.location_on_outlined,
                            color: Color(0xFFAAAAAA), size: 14),
                        const SizedBox(width: 4),
                        Text(
                          doc.distance,
                          style: const TextStyle(
                              fontSize: 12, color: Color(0xFFAAAAAA)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Recent Doctors Row ─────────────────────────────────────────────────
  Widget _buildRecentDoctors() {
    return SizedBox(
      height: 100,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: recentDoctors.length,
        separatorBuilder: (_, __) => const SizedBox(width: 20),
        itemBuilder: (context, index) {
          final doc = recentDoctors[index];
          return Column(
            children: [
              // Circle avatar
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: ClipOval(
                  child: Image.network(
                    doc.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => _avatarPlaceholder(60),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                doc.name,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF1A1A1A),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  // ── Placeholder avatar ─────────────────────────────────────────────────
  Widget _avatarPlaceholder(double size) {
    return Container(
      width: size,
      height: size,
      color: const Color(0xFFE1F5EE),
      child: Icon(Icons.person, size: size * 0.45, color: const Color(0xFF1D9E75)),
    );
  }
}