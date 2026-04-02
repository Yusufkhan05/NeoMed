import 'package:flutter/material.dart';

// ─── Doctor Model ──────────────────────────────────────────────────────────
class Doctor {
  final String name;
  final String specialty;
  final double rating;
  final String distance;
  final String imagePath; // asset yoki network URL

  const Doctor({
    required this.name,
    required this.specialty,
    required this.rating,
    required this.distance,
    required this.imagePath,
  });
}

// ─── Sample Data ───────────────────────────────────────────────────────────
final List<Doctor> doctors = [
  Doctor(
    name: 'Dr. Marcus Horizon',
    specialty: 'Cardiologist',
    rating: 4.7,
    distance: '800m away',
    imagePath: "assets/images/img_1.png",
  ),
  Doctor(
    name: 'Dr. Maria Elena',
    specialty: 'Psychologist',
    rating: 4.7,
    distance: '800m away',
    imagePath: 'assets/images/img_2.png',
  ),
  Doctor(
    name: 'Dr. Stefi Jessi',
    specialty: 'Orthopedist',
    rating: 4.7,
    distance: '800m away',
    imagePath: 'assets/images/img_3.png',
  ),
  Doctor(
    name: 'Dr. Gerty Cori',
    specialty: 'Orthopedist',
    rating: 4.7,
    distance: '800m away',
    imagePath: 'assets/images/img_4.png',
  ),
  Doctor(
    name: 'Dr. Diandra',
    specialty: 'Orthopedist',
    rating: 4.7,
    distance: '800m away',
    imagePath: 'assets/images/img_4.png',
  ),
  Doctor(
    name: 'Dr. Diandra',
    specialty: 'Orthopedist',
    rating: 4.7,
    distance: '800m away',
    imagePath: 'assets/images/img_4.png',
  ),
  Doctor(
    name: 'Dr. Diandra',
    specialty: 'Orthopedist',
    rating: 4.7,
    distance: '800m away',
    imagePath: 'assets/images/img_4.png',
  ),
  Doctor(
    name: 'Dr. Diandra',
    specialty: 'Orthopedist',
    rating: 4.7,
    distance: '800m away',
    imagePath: 'assets/images/img_4.png',
  ),
];

// ─── Top Doctor Page ───────────────────────────────────────────────────────
class TopDoctorPage extends StatelessWidget {
  const TopDoctorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(context),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        itemCount: doctors.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) => _DoctorCard(doctor: doctors[index]),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      leading: IconButton(
        icon: const Icon(
          Icons.arrow_back_ios_new_rounded,
          color: Color(0xFF1A1A1A),
          size: 20,
        ),
        onPressed: () => Navigator.of(context).maybePop(),
      ),
      title: const Text(
        'Eng yaxshi shifokorlar',
        style: TextStyle(
          color: Color(0xFF1A1A1A),
          fontSize: 17,
          fontWeight: FontWeight.w600,
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(
            Icons.more_vert_rounded,
            color: Color(0xFF1A1A1A),
            size: 22,
          ),
          onPressed: () {},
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
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // ── Doctor Image ─────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.only(left: 6),
            child: ClipRRect(
              borderRadius:  BorderRadius.circular(10),
              child: Image.asset(
                doctor.imagePath,
                width: 110,
                height: 110,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  width: 110,
                  height: 110,
                  color: const Color(0xFFE1F5EE),
                  child: const Icon(
                    Icons.person,
                    size: 40,
                    color: Color(0xFF1D9E75),
                  ),
                ),
              ),
            ),
          ),

          // ── Doctor Info ───────────────────────────────────────────────
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name
                  Text(
                    doctor.name,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1A1A1A),
                    ),
                  ),
                  const SizedBox(height: 3),

                  // Specialty
                  Text(
                    doctor.specialty,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFFAAAAAA),
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Rating
                  Row(
                    children: [
                      const Icon(
                        Icons.star_rounded,
                        color: Color(0xFF1D9E75),
                        size: 16,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        doctor.rating.toStringAsFixed(1),
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1D9E75),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),

                  // Distance
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        color: Color(0xFFAAAAAA),
                        size: 14,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        doctor.distance,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFFAAAAAA),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}