import 'package:comfomed/pages/login_page.dart';
import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1ABC9C),
      body: Column(
        children: [
          Expanded(
            flex: 5,
            child: Stack(
              children: [
                Positioned.fill(child: CustomPaint(painter: _BgPainter())),
                SafeArea(
                  child: Column(
                    children: [
                      Align(
                        alignment: Alignment.topRight,
                        child: Padding(
                          padding: const EdgeInsets.only(right: 8, top: 4),
                          child: IconButton(
                            icon: const Icon(Icons.more_vert,
                                color: Colors.white, size: 26),
                            onPressed: () {},
                          ),
                        ),
                      ),
                      Stack(
                        children: [
                          Container(
                            width: 90,
                            height: 90,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 3),
                            ),
                            child: ClipOval(
                              child: Image.network(
                                'https://avatars.mds.yandex.net/i?id=75774b3c54052e19bb983ab56910a4482d359c64-9848488-images-thumbs&n=13',
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => Container(
                                  color: const Color(0xFF0FA882),
                                  child: const Icon(Icons.person,
                                      size: 50, color: Colors.white),
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: Container(
                              width: 26,
                              height: 26,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                border: Border.all(
                                    color: const Color(0xFF1ABC9C), width: 1.5),
                              ),
                              child: const Icon(Icons.camera_alt,
                                  size: 14, color: Color(0xFF1ABC9C)),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Xurshid',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 32),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _buildStat(
                                icon: Icons.favorite_outline,
                                label: 'Heart rate',
                                value: '215bpm'),
                            _buildDivider(),
                            _buildStat(
                                icon: Icons.local_fire_department_outlined,
                                label: 'Calories',
                                value: '756cal'),
                            _buildDivider(),
                            _buildStat(
                                icon: Icons.fitness_center,
                                label: 'Weight',
                                value: '103lbs'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ── BOTTOM ────────────────────────────────────────────────────
          Expanded(
            flex: 7,
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(32),
                  topRight: Radius.circular(32),
                ),
              ),
              padding: const EdgeInsets.fromLTRB(20, 28, 20, 20),
              child: Column(
                children: [
                  // ✅ Har bir onTap ga Navigator.push qo'shildi
                  _buildMenuItem(
                    icon: Icons.bookmark_border,
                    label: 'My Saved',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const _MySavedPage()),
                    ),
                  ),
                  _buildMenuItem(
                    icon: Icons.calendar_today_outlined,
                    label: 'Appointmnet',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const _AppointmentPage()),
                    ),
                  ),
                  _buildMenuItem(
                    icon: Icons.credit_card_outlined,
                    label: 'Payment Method',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const _PaymentPage()),
                    ),
                  ),
                  _buildMenuItem(
                    icon: Icons.chat_bubble_outline,
                    label: 'FAQs',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const _FaqsPage()),
                    ),
                  ),
                  _buildMenuItem(
                    icon: Icons.logout,
                    label: 'Logout',
                    isLogout: true,
                    onTap: () => _showLogoutDialog(context),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Logout dialog ──────────────────────────────────────────────────────
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Chiqish',
            style: TextStyle(fontWeight: FontWeight.w700)),
        content: const Text('Hisobdan chiqishni xohlaysizmi?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Bekor qilish',
                style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => LoginPage()),
                    (route) => false, // ✅ barcha oldingi sahifalarni o'chiradi
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE53935),
              shape: const StadiumBorder(),
            ),
            child: const Text('Chiqish',
                style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _buildStat(
      {required IconData icon,
        required String label,
        required String value}) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 22),
        const SizedBox(height: 6),
        Text(label,
            style: const TextStyle(color: Colors.white70, fontSize: 11)),
        const SizedBox(height: 2),
        Text(value,
            style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w700)),
      ],
    );
  }

  Widget _buildDivider() {
    return Container(
        height: 40, width: 1, color: Colors.white.withOpacity(0.4));
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool isLogout = false,
  }) {
    final textColor =
    isLogout ? const Color(0xFFE53935) : const Color(0xFF1A1A1A);
    final iconBg =
    isLogout ? const Color(0xFFFFEBEE) : const Color(0xFFE8F8F3);
    final iconColor =
    isLogout ? const Color(0xFFE53935) : const Color(0xFF1ABC9C);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 6),
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
        decoration: const BoxDecoration(
          border:
          Border(bottom: BorderSide(color: Color(0xFFF0F0F0), width: 1)),
        ),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                  color: iconBg, borderRadius: BorderRadius.circular(12)),
              child: Icon(icon, color: iconColor, size: 20),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(label,
                  style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: textColor)),
            ),
            Icon(Icons.arrow_forward_ios,
                size: 16,
                color: isLogout
                    ? const Color(0xFFE53935)
                    : const Color(0xFFAAAAAA)),
          ],
        ),
      ),
    );
  }
}

class _BgPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.08)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    final cx = size.width * 0.88;
    final cy = size.height * 0.12;
    for (final r in [
      size.width * 0.22,
      size.width * 0.38,
      size.width * 0.55
    ]) {
      canvas.drawCircle(Offset(cx, cy), r, paint);
    }
  }

  @override
  bool shouldRepaint(_BgPainter old) => false;
}

// ═══════════════════════════════════════════════════════════════════════════
// Placeholder sahifalar — o'zingizning real sahifalaringiz bilan almashtiring
// ═══════════════════════════════════════════════════════════════════════════

class _MySavedPage extends StatelessWidget {
  const _MySavedPage();
  @override
  Widget build(BuildContext context) => _PlaceholderPage(
    title: 'My Saved',
    icon: Icons.bookmark_border,
    color: const Color(0xFF1ABC9C),
  );
}

class _AppointmentPage extends StatelessWidget {
  const _AppointmentPage();
  @override
  Widget build(BuildContext context) => _PlaceholderPage(
    title: 'Appointmnet',
    icon: Icons.calendar_today_outlined,
    color: const Color(0xFF1ABC9C),
  );
}

class _PaymentPage extends StatelessWidget {
  const _PaymentPage();
  @override
  Widget build(BuildContext context) => _PlaceholderPage(
    title: 'Payment Method',
    icon: Icons.credit_card_outlined,
    color: const Color(0xFF1ABC9C),
  );
}

class _FaqsPage extends StatelessWidget {
  const _FaqsPage();
  @override
  Widget build(BuildContext context) => _PlaceholderPage(
    title: 'FAQs',
    icon: Icons.chat_bubble_outline,
    color: const Color(0xFF1ABC9C),
  );
}

// ── Umumiy placeholder widget ─────────────────────────────────────────────
class _PlaceholderPage extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;

  const _PlaceholderPage({
    required this.title,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios,
              color: Colors.black87, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.black87,
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 40, color: color),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1A1A1A),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Bu sahifa tayyorlanmoqda...',
              style: TextStyle(fontSize: 14, color: Color(0xFFAAAAAA)),
            ),
          ],
        ),
      ),
    );
  }
}