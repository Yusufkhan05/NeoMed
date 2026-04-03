import 'package:flutter/material.dart';

class DorilarPage extends StatefulWidget {
  const DorilarPage({super.key});

  @override
  State<DorilarPage> createState() => _DorilarPageState();
}

class _DorilarPageState extends State<DorilarPage> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  final List<Dori> mashxurDorilar = [
    Dori(name: 'Panadol', desc: '20dona', price: 180000, color: const Color(0xFFE3F0FB), image: "https://avatars.mds.yandex.net/i?id=4e39d1706dfadb671dfc6c5e127a5b0210a0a405-10702804-images-thumbs&n=13"),
    Dori(name: 'Bodrex Herbal', desc: '100ml', price: 89000, color: const Color(0xFFE8F5E9), image: "https://avatars.mds.yandex.net/i?id=9d582379042e1a54e21764951a58248f2d813e6a-8901646-images-thumbs&n=13"),
    Dori(name: 'Konidin', desc: '3dona', price: 62000, color: const Color(0xFFE3F0FB), image: "https://avatars.mds.yandex.net/i?id=f7c67ff7ef21fe2396eae8c67e248cb3f1ecd13e-4756639-images-thumbs&n=13"),
    Dori(name: 'Aspirin', desc: '10dona', price: 45000, color: const Color(0xFFFFF3E0), image: "https://avatars.mds.yandex.net/i?id=d3bb89c1468efb8072ddbf970dba220c4032e996-9029350-images-thumbs&n=13"),
    Dori(name: 'Ibuprofen', desc: '20dona', price: 55000, color: const Color(0xFFFCE4EC), image: "https://avatars.mds.yandex.net/i?id=5c7aed16fd7045cc5d217f05b90cbe5812366ed4-10332935-images-thumbs&n=13"),
    Dori(name: 'Amoxicillin', desc: '30dona', price: 120000, color: const Color(0xFFE8F5E9), image: "https://avatars.mds.yandex.net/i?id=48b912e75d37708a9e5af5f63d3b1877b4eeee1c-5234922-images-thumbs&n=13"),
    Dori(name: 'Cetirizine', desc: '10dona', price: 38000, color: const Color(0xFFE3F0FB), image: "https://avatars.mds.yandex.net/i?id=1a9d3aa1a00fd27bd1d0de7a49ce5abe76f657cc-12613260-images-thumbs&n=13"),
    Dori(name: 'Omeprazole', desc: '14dona', price: 72000, color: const Color(0xFFF3E5F5), image: "https://avatars.mds.yandex.net/i?id=502dff3527adc291c8bebf1c849152302c7ba25d-5575082-images-thumbs&n=13"),
    Dori(name: 'Metformin', desc: '60dona', price: 95000, color: const Color(0xFFE0F7FA), image: "https://avatars.mds.yandex.net/i?id=b0c2816f552f9a68d0fafc6c4370231eae0b24a7-5192183-images-thumbs&n=13"),
    Dori(name: 'Losartan', desc: '30dona', price: 110000, color: const Color(0xFFFFF9C4), image: "https://avatars.mds.yandex.net/i?id=5d5f7678c54993d8c746ba554572a53860b63851-5354520-images-thumbs&n=13"),
  ];

  final List<Dori> sotuvdaDorilar = [
    Dori(name: 'OBH Combi', desc: '75ml', price: 125000, color: const Color(0xFFE3F0FB), image: "https://avatars.mds.yandex.net/i?id=6bba19722e84995f98a2e8a4b641ccfa58973a82-12753022-images-thumbs&n=13"),
    Dori(name: 'Betadine', desc: '30ml', price: 68000, color: const Color(0xFFFFF3E0), image: "https://avatars.mds.yandex.net/i?id=f08ee115878ca79cf7e5d7fb468f2822653828af-4076180-images-thumbs&n=13"),
    Dori(name: 'Bodrexin', desc: '75ml', price: 68000, color: const Color(0xFFE8F5E9), image: "https://avatars.mds.yandex.net/i?id=744c1d3bd23fff17a966a526ac127c93e29e1c87-15251044-images-thumbs&n=13"),
    Dori(name: 'Neozep', desc: '10dona', price: 52000, color: const Color(0xFFFCE4EC), image: "https://avatars.mds.yandex.net/i?id=aea676fb2d942ab0f99ca3966713de8d046a18da-4347438-images-thumbs&n=13"),
    Dori(name: 'Antasida', desc: '60ml', price: 43000, color: const Color(0xFFE3F0FB), image: "https://avatars.mds.yandex.net/i?id=141d744294626fa9caff1ad253a979a8ba83c88f-5220849-images-thumbs&n=13"),
    Dori(name: 'Vitamin C', desc: '30dona', price: 35000, color: const Color(0xFFFFF9C4), image: "https://avatars.mds.yandex.net/i?id=dbfa69e2ff3560083a0d2471b9e8871196239334-4533159-images-thumbs&n=13"),
    Dori(name: 'Zinc Tablet', desc: '20dona', price: 42000, color: const Color(0xFFE0F7FA), image: "https://avatars.mds.yandex.net/i?id=7c9a2a6cea231c819925df96c30f0a4d576b8ee9-8187767-images-thumbs&n=13"),
    Dori(name: 'Diclofenac', desc: '10dona', price: 58000, color: const Color(0xFFF3E5F5), image: "https://avatars.mds.yandex.net/i?id=3ad10b7223988f21d640303a54311d136a3c9b25-5231980-images-thumbs&n=13"),
    Dori(name: 'Ranitidine', desc: '30dona', price: 65000, color: const Color(0xFFE8F5E9), image: "https://avatars.mds.yandex.net/i?id=b8c9523745bb468f2efaefb7aa9fd5eba32c7bc1-4519035-images-thumbs&n=13"),
    Dori(name: 'Amlodipine', desc: '30dona', price: 88000, color: const Color(0xFFFCE4EC), image: "https://avatars.mds.yandex.net/i?id=fdcc2e561f67f342bab053205ad67a2461742cc3-13322296-images-thumbs&n=13"),
    Dori(name: 'Furosemide', desc: '20dona', price: 47000, color: const Color(0xFFE3F0FB), image: "https://avatars.mds.yandex.net/i?id=c98ffaf1bc2e5238ec9bc79ca574345d08fdee08-5256019-images-thumbs&n=13"),
    Dori(name: 'Simvastatin', desc: '30dona', price: 105000, color: const Color(0xFFFFF3E0), image: "https://avatars.mds.yandex.net/i?id=b6e4eebd62a4bd8b2e0ff30c4826459534c65244-4011439-images-thumbs&n=13"),
    Dori(name: 'Clopidogrel', desc: '28dona', price: 145000, color: const Color(0xFFE0F7FA), image: "https://avatars.mds.yandex.net/i?id=48c51525ba4fca637f62e95519e7973130b755a7-4028342-images-thumbs&n=13"),
    Dori(name: 'Atorvastatin', desc: '30dona', price: 130000, color: const Color(0xFFF3E5F5), image: "https://avatars.mds.yandex.net/i?id=75aa046cedde6a7122de08cd385a3666ef2ccb03-4552813-images-thumbs&n=13"),
    Dori(name: 'Tramadol', desc: '10dona', price: 92000, color: const Color(0xFFFFF9C4), image: "https://avatars.mds.yandex.net/i?id=538d3182a8f3f0bb8839683d16cdf953f252443a-5176811-images-thumbs&n=13"),
    Dori(name: 'Dexamethasone', desc: '10dona', price: 38000, color: const Color(0xFFE8F5E9), image: "https://avatars.mds.yandex.net/i?id=c8f71ed3fb32b803e79ce7c1f6edd1c8d05e30af-5288661-images-thumbs&n=13"),
    Dori(name: 'Ciprofloxacin', desc: '10dona', price: 75000, color: const Color(0xFFFCE4EC), image: "https://avatars.mds.yandex.net/i?id=28c70b014e3d94e8d66af16abe197adf4df60276-5360050-images-thumbs&n=13"),
    Dori(name: 'Metronidazole', desc: '30dona', price: 48000, color: const Color(0xFFE3F0FB), image: "https://avatars.mds.yandex.net/i?id=d74ec17703c87314a1536b493f5fafa738a5b1ee-10105039-images-thumbs&n=13"),
    Dori(name: 'Clindamycin', desc: '16dona', price: 115000, color: const Color(0xFFFFF3E0), image: "https://avatars.mds.yandex.net/i?id=1e6eea20b59a1d7f42ca5ed369fe2c1647043388-4569015-images-thumbs&n=13"),
    Dori(name: 'Azithromycin', desc: '6dona', price: 98000, color: const Color(0xFFE0F7FA), image: "https://avatars.mds.yandex.net/i?id=669cf003f6c6de391f4befdd1c2c722b2c0fad857d6d32e7-4571706-images-thumbs&n=13"),
  ];

  List<Dori> get _filteredMashxur => mashxurDorilar
      .where((d) => d.name.toLowerCase().contains(_searchQuery.toLowerCase()))
      .toList();

  List<Dori> get _filteredSotuvda => sotuvdaDorilar
      .where((d) => d.name.toLowerCase().contains(_searchQuery.toLowerCase()))
      .toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black87, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Dorilar',
          style: TextStyle(
            color: Colors.black87,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined, color: Colors.black87),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),

            // ── Search ────────────────────────────────────────────────
            _buildSearchBar(),

            const SizedBox(height: 16),

            // ── Banner ────────────────────────────────────────────────
            _buildBanner(),

            const SizedBox(height: 24),

            // ── Mashxur dorilar ───────────────────────────────────────
            _buildSectionHeader('Mashxur dorilar', () {}),
            const SizedBox(height: 12),
            _buildDoriGrid(_filteredMashxur),

            const SizedBox(height: 24),

            // ── Sotuvda mavjud dorilar ────────────────────────────────
            _buildSectionHeader('Sotuvda mavjud dorilar', () {}),
            const SizedBox(height: 12),
            _buildDoriGrid(_filteredSotuvda),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      height: 46,
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(50),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          const Icon(Icons.search, color: Color(0xFFAAAAAA), size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: _searchController,
              onChanged: (v) => setState(() => _searchQuery = v),
              decoration: const InputDecoration(
                hintText: 'Dorilarni qidirish',
                hintStyle: TextStyle(color: Color(0xFFAAAAAA), fontSize: 14),
                border: InputBorder.none,
                isDense: true,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBanner() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFE1F5EE),
        borderRadius: BorderRadius.circular(18),
      ),
      padding: const EdgeInsets.all(18),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Retsept orqali qulay va\ntez buyurtma qiling',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF085041),
                    height: 1.35,
                  ),
                ),
                const SizedBox(height: 14),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1ABC9C),
                    foregroundColor: Colors.white,
                    shape: const StadiumBorder(),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 18, vertical: 10),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Retseptni kiritish',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // Placeholder image
          Container(
            clipBehavior: Clip.antiAlias,
            width: 110,
            height: 100,
            decoration: BoxDecoration(
              color: const Color(0xFFB2DFDB),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Image.network("https://avatars.mds.yandex.net/i?id=c791dc1753c8d84749388d054726367e967b6ec6-5288161-images-thumbs&n=13", fit: BoxFit.cover,)
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, VoidCallback onTap) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1A1A1A),
          ),
        ),
        GestureDetector(
          onTap: onTap,
          child: const Text(
            'Hammasi',
            style: TextStyle(
              fontSize: 13,
              color: Color(0xFF1ABC9C),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDoriGrid(List<Dori> list) {
    if (list.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Text('Hech narsa topilmadi',
              style: TextStyle(color: Colors.grey)),
        ),
      );
    }
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.72,
      ),
      itemCount: list.length,
      itemBuilder: (context, i) => _DoriCard(dori: list[i]),
    );
  }
}

// ── Dori modeli ──────────────────────────────────────────────────────────
class Dori {
  final String name;
  final String desc;
  final int price;
  final Color color;
  final String image;

  Dori({
    required this.name,
    required this.desc,
    required this.price,
    required this.color,
    required this.image,
  });
}

// ── Dori kartochkasi ─────────────────────────────────────────────────────
class _DoriCard extends StatefulWidget {
  final Dori dori;
  const _DoriCard({required this.dori});

  @override
  State<_DoriCard> createState() => _DoriCardState();
}

class _DoriCardState extends State<_DoriCard> {
  bool _added = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFEEEEEE), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Rasm
          Center(
            child: Container(
              clipBehavior: Clip.antiAlias,
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                // color: widget.dori.color,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Image.network("${widget.dori.image}", fit: BoxFit.cover,),
            ),
          ),
          const SizedBox(height: 8),

          // Ism
          Text(
            widget.dori.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1A1A1A),
            ),
          ),
          const SizedBox(height: 2),

          // Tavsif
          Text(
            widget.dori.desc,
            style: const TextStyle(fontSize: 10, color: Color(0xFFAAAAAA)),
          ),
          const Spacer(),

          // Narx + savat
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Text(
                  '${_formatPrice(widget.dori.price)}',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1A1A1A),
                  ),
                ),
              ),
              GestureDetector(
                onTap: () => setState(() => _added = !_added),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                    color: _added
                        ? const Color(0xFF1ABC9C)
                        : const Color(0xFF1ABC9C),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    _added ? Icons.check : Icons.add,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatPrice(int price) {
    final s = price.toString();
    if (s.length <= 3) return s;
    final buf = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buf.write('.');
      buf.write(s[i]);
    }
    return buf.toString();
  }
}