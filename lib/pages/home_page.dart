import 'package:comfomed/pages/doctors_page.dart';
import 'package:comfomed/pages/find_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  final List<Doctor> _doctors = [
    Doctor(
      name: 'Dr. Marcus Horiz',
      specialty: 'Cardiologist',
      rating: 4.7,
      distance: '900m uzoqlikda',
      initials: 'assets/images/img_1.png',
      color: const Color(0xFF185FA5),
      bgColor: const Color(0xFFB5D4F4),
    ),
    Doctor(
      name: 'Dr. Maria Elena',
      specialty: 'Psychologist',
      rating: 4.8,
      distance: '1.5km uzoqlikda',
      initials: "assets/images/img_2.png",
      color: const Color(0xFF993556),
      bgColor: const Color(0xFFF4C0D1),
    ),
    Doctor(
      name: 'Dr. Stevi Jess',
      specialty: 'Orthopedist',
      rating: 4.6,
      distance: '2km uzoqlikda',
      initials: 'assets/images/img_3.png',
      color: const Color(0xFF3B6D11),
      bgColor: const Color(0xFFC0DD97),
    ),
    Doctor(
      name: 'Dr. Lucy',
      specialty: 'Orthopedist',
      rating: 3.3,
      distance: '1.2km uzoqlikda',
      initials: 'assets/images/img_4.png',
      color: const Color(0xFF3B6D11),
      bgColor: const Color(0xFFC0DD97),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              _buildSearchBar(),
              _buildCategories(context),
              _buildBanner(),
              _buildTopDoctors(),
              _buildHealthArticles(),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // ─── Header ───────────────────────────────────────────────────────────────
  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              'Sog‘lig‘ingiz uchun eng to‘g‘ri yechimni toping',
              style: const TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1A1A1A),
                height: 1.25,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFE0E0E0), width: 1),
            ),
            child: const Icon(
              Icons.notifications_outlined,
              size: 20,
              color: Color(0xFF333333),
            ),
          ),
        ],
      ),
    );
  }

  // ─── Search Bar ────────────────────────────────────────────────────────────
  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: const Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(50),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: TextField(
          // readOnly: true,
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (context)=>FindDoctorsPage()));
          },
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

  // ─── Category Icons ────────────────────────────────────────────────────────
  Widget _buildCategories(BuildContext context) {
    final categories = [
      {'label': 'Shifokor', 'icon': Icons.monitor_heart_outlined},
      {'label': 'Dorixona', 'icon': Icons.medication_outlined},
      {'label': 'Kasalxona', 'icon': Icons.local_hospital_outlined},
      {'label': 'Tez Yordam', 'icon': Icons.airport_shuttle_outlined},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: categories.asMap().entries.map((entry) {
          int index = entry.key;
          var cat = entry.value;

          return GestureDetector(
            onTap: () {
              // Har bir indexga qarab sahifaga o'tish
              if (index == 0) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => TopDoctorPage()),
                );
              }
            },
            child: _CategoryItem(
              label: cat['label'] as String,
              icon: cat['icon'] as IconData,
            ),
          );
        }).toList(),
      ),
    );
  }

  // ─── Banner ────────────────────────────────────────────────────────────────
  Widget _buildBanner() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFE1F5EE),
          borderRadius: BorderRadius.circular(20),
        ),
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Oilangiz sog‘lig‘ini\nerta himoya qiling',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF085041),
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0F6E56),
                      foregroundColor: Colors.white,
                      shape: const StadiumBorder(),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 10),
                      elevation: 0,
                    ),
                    child: const Text(
                      'Batafsil ma’lumot',
                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 140,
              height: 140,
              // decoration: const BoxDecoration(
              //   color: Color(0xFF9FE1CB),
              //   shape: BoxShape.circle,
              // ),
              child: Image.asset("assets/images/img.png"),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Top Doctors ───────────────────────────────────────────────────────────
  Widget _buildTopDoctors() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 14),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Eng yaxshi shifokorlar',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1A1A1A),
                ),
              ),
              GestureDetector(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context) => TopDoctorPage(),));
                },
                child: Text(
                  'Barchasini ko‘rish',
                  style: TextStyle(
                    fontSize: 13,
                    color: const Color(0xFF1D9E75),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 160,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: _doctors.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, i) => _DoctorCard(doctor: _doctors[i]),
          ),
        ),
      ],
    );
  }

  // ─── Health Articles ───────────────────────────────────────────────────────
  Widget _buildHealthArticles() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 14),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Tibbiy maslahatlar',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1A1A1A),
                ),
              ),
              Text(
                'Barchasini ko‘rish',
                style: TextStyle(
                  fontSize: 13,
                  color: const Color(0xFF1D9E75),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: _ArticleCard(
            title: 'Oila salomatligi uchun eng yaxshi 5 ta vitamin',
            readTime: '3 min read',
            category: 'Health tips',
            image: "assets/images/dori.png",
          ),
        ),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: _ArticleCard(
            title: 'Immunitetni tabiiy ravishda oshirish usullari',
            readTime: '5 min read',
            category: 'Wellness',
            image: "assets/images/dori2.png",
          ),
        ),
      ],
    );
  }

  // ─── Bottom Navigation ─────────────────────────────────────────────────────
  Widget _buildBottomNav() {
    return BottomNavigationBar(
      currentIndex: _currentIndex,
      onTap: (i) => setState(() => _currentIndex = i),
      selectedItemColor: const Color(0xFF1D9E75),
      unselectedItemColor: const Color(0xFFAAAAAA),
      showUnselectedLabels: true,
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      elevation: 12,
      selectedLabelStyle: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
      unselectedLabelStyle: const TextStyle(fontSize: 11),
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home_outlined), activeIcon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), activeIcon: Icon(Icons.chat_bubble), label: 'Chat'),
        BottomNavigationBarItem(icon: Icon(Icons.calendar_today_outlined), activeIcon: Icon(Icons.calendar_today), label: 'Schedule'),
        BottomNavigationBarItem(icon: Icon(Icons.person_outline), activeIcon: Icon(Icons.person), label: 'Profile'),
      ],
    );
  }
}

// ─── Doctor Model ──────────────────────────────────────────────────────────
class Doctor {
  final String name;
  final String specialty;
  final double rating;
  final String distance;
  final String initials;
  final Color color;
  final Color bgColor;
  final String? image;

  Doctor({
    required this.name,
    required this.specialty,
    required this.rating,
    required this.distance,
    required this.initials,
    required this.color,
    required this.bgColor,
    this.image
  });
}

// ─── Category Item Widget ──────────────────────────────────────────────────
class _CategoryItem extends StatelessWidget {
  final String label;
  final IconData icon;

  const _CategoryItem({required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: const Color(0xFFE1F5EE),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(icon, color: const Color(0xFF1D9E75), size: 26),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Color(0xFF666666),
          ),
        ),
      ],
    );
  }
}

// ─── Doctor Card Widget ────────────────────────────────────────────────────
class _DoctorCard extends StatelessWidget {
  final Doctor doctor;

  const _DoctorCard({required this.doctor});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 116,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFEEEEEE), width: 1),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Avatar
          CircleAvatar(
            radius: 26,
            backgroundColor: doctor.bgColor,
            backgroundImage: AssetImage(doctor.initials),
          ),
          const SizedBox(height: 8),
          // Name
          Text(
            doctor.name,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1A1A1A),
            ),
          ),
          const SizedBox(height: 2),
          // Specialty
          Text(
            doctor.specialty,
            style: const TextStyle(
              fontSize: 10,
              color: Color(0xFFAAAAAA),
            ),
          ),
          const SizedBox(height: 6),
          // Rating
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.star, color: Color(0xFFEF9F27), size: 12),
              const SizedBox(width: 2),
              Text(
                doctor.rating.toString(),
                style: const TextStyle(fontSize: 10, color: Color(0xFF555555)),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            doctor.distance,
            style: const TextStyle(fontSize: 10, color: Color(0xFFAAAAAA)),
          ),
        ],
      ),
    );
  }
}

// ─── Article Card Widget ───────────────────────────────────────────────────
class _ArticleCard extends StatelessWidget {
  final String title;
  final String readTime;
  final String category;
  final String image;

  const _ArticleCard({
    required this.title,
    required this.readTime,
    required this.category,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF7FAF9),
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          // Thumbnail
          Container(
            clipBehavior: Clip.antiAlias,
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: const Color(0xFF9FE1CB),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Image.asset(image, fit: BoxFit.cover,)
          ),
          const SizedBox(width: 14),
          // Text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1A1A1A),
                    height: 1.3,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Text(
                  '$readTime • $category',
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFFAAAAAA),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}